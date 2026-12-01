import 'dart:async';

import 'package:firebase_database/firebase_database.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/firebase/firebase_paths.dart';
import 'package:zappit/core/firebase/session_repository.dart';
import 'package:zappit/core/realtime/command_bus.dart';
import 'package:zappit/features/connection/connection_controller.dart';
import 'package:zappit/protocol/remote_command.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';

/// DEV (debug builds only, More > Developer): round trips phone → selected
/// browser → phone over Ably and over RTDB at the same moment, to see whether
/// commands could move from Ably to RTDB (`docs/Ably MAU 요금제 분석.md`).
///
/// - Ably: the `echo` command; the extension's background answers with an
///   `ack` right away (no tab involved). Same path as every remote button.
/// - RTDB: the app writes `session/{uid}/latency/ping`; the selected browser
///   writes `session/{uid}/latency/pong` with the same `seq`. "Write" is when
///   the server confirmed the ping (phone → us-central1 and back).
///
/// Round 1 is a warm-up and is left out of the summary.
class LatencyTestPage extends ConsumerStatefulWidget {
  const LatencyTestPage({super.key});

  @override
  ConsumerState<LatencyTestPage> createState() => _LatencyTestPageState();
}

const _rounds = 20;
const _gap = Duration(milliseconds: 400);
const _timeout = Duration(seconds: 4);

class _Round {
  _Round(this.n);

  final int n;
  int? ably;
  int? rtdb;
  int? rtdbWrite;
}

class _LatencyTestPageState extends ConsumerState<LatencyTestPage> {
  final _results = <_Round>[];
  bool _running = false;
  String? _error;

  Future<void> _run() async {
    final uid = ref.read(currentUidProvider);
    final status = ref.read(connectionStatusProvider);
    final target = status.selected;
    if (uid == null || target == null || !status.canSendCommands) {
      setState(() => _error = 'Connect to a browser first (the remote must show Connected).');
      return;
    }
    setState(() {
      _running = true;
      _error = null;
      _results.clear();
    });

    final base = FirebaseDatabase.instance.ref('${FirebasePaths.session(uid)}/latency');
    final bus = ref.read(commandBusProvider);
    // seq → (clock, completes with the elapsed ms when the pong arrives)
    final pending = <int, (Stopwatch, Completer<int>)>{};
    final pongs = base.child('pong').onValue.listen((event) {
      final value = event.snapshot.value;
      if (value is! Map) return;
      final seq = (value['seq'] as num?)?.toInt();
      final entry = pending.remove(seq);
      if (entry != null && !entry.$2.isCompleted) entry.$2.complete(entry.$1.elapsedMilliseconds);
    });

    final seqBase = DateTime.now().millisecondsSinceEpoch;
    try {
      for (var i = 0; i < _rounds && mounted; i++) {
        final seq = seqBase + i;
        final round = _Round(i + 1);
        final clock = Stopwatch()..start();
        final pong = Completer<int>();
        pending[seq] = (clock, pong);

        final ably = bus.send(RemoteCommand.echo(seq), handleErrors: false, timeout: _timeout).then((ack) {
          if (ack.ok) round.ably = clock.elapsedMilliseconds;
        });
        final rtdb = () async {
          await base.child('ping').set({'seq': seq, 'target': target.instanceId});
          round.rtdbWrite = clock.elapsedMilliseconds;
        }()
            .catchError((Object e) => debugPrint('latency ping failed: $e'));
        final rtdbPong = pong.future.timeout(_timeout).then<void>((ms) => round.rtdb = ms).catchError((Object _) {});

        await Future.wait([ably, rtdb, rtdbPong]);
        pending.remove(seq);
        if (!mounted) return;
        setState(() => _results.add(round));
        await Future<void>.delayed(_gap);
      }
    } finally {
      await pongs.cancel();
      unawaited(base.remove().catchError((Object _) {}));
      if (mounted) setState(() => _running = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final status = ref.watch(connectionStatusProvider);
    final warm = _results.where((r) => r.n > 1).toList();

    return Scaffold(
      backgroundColor: t.bgBase,
      appBar: AppBar(title: const Text('Latency test')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.space4),
          children: [
            Text(
              'Browser: ${status.selectedLabel ?? '–'}\n'
              '$_rounds rounds, Ably and RTDB sent at the same moment. Round trip phone → browser → phone, in ms. '
              'Round 1 is a warm-up (not in the summary). RTDB is in us-central1; Ably uses the nearest edge.',
              style: AppText.label.copyWith(color: t.inkMuted),
            ),
            const SizedBox(height: AppTokens.space4),
            ZpButton(
              label: _running ? 'Running… ${_results.length}/$_rounds' : 'Start',
              style: ZpButtonStyle.accent,
              onPressed: _running ? null : _run,
            ),
            if (_error != null) ...[
              const SizedBox(height: AppTokens.space3),
              Text(_error!, style: AppText.label.copyWith(color: t.signalLive)),
            ],
            if (warm.isNotEmpty) ...[
              const SizedBox(height: AppTokens.space6),
              const ZpSectionTitle('Summary (rounds 2+)'),
              _Table(
                header: const ['', 'min', 'median', 'p90', 'max', 'fail'],
                rows: [
                  _stats('Ably', warm.map((r) => r.ably).toList()),
                  _stats('RTDB', warm.map((r) => r.rtdb).toList()),
                  _stats('RTDB write', warm.map((r) => r.rtdbWrite).toList()),
                ],
              ),
            ],
            if (_results.isNotEmpty) ...[
              const SizedBox(height: AppTokens.space6),
              const ZpSectionTitle('Rounds'),
              _Table(
                header: const ['#', 'Ably', 'RTDB', 'RTDB write'],
                rows: [
                  for (final r in _results) ['${r.n}', _ms(r.ably), _ms(r.rtdb), _ms(r.rtdbWrite)],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  static String _ms(int? v) => v == null ? '✕' : '$v';

  static List<String> _stats(String name, List<int?> values) {
    final ok = values.whereType<int>().toList()..sort();
    final failed = values.length - ok.length;
    if (ok.isEmpty) return [name, '–', '–', '–', '–', '$failed'];
    int at(double q) => ok[((ok.length - 1) * q).round()];
    return [name, '${ok.first}', '${at(0.5)}', '${at(0.9)}', '${ok.last}', '$failed'];
  }
}

class _Table extends StatelessWidget {
  const _Table({required this.header, required this.rows});

  final List<String> header;
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    Widget cell(String text, {bool head = false, bool first = false}) => Expanded(
          flex: first ? 3 : 2,
          child: Text(
            text,
            textAlign: first ? TextAlign.start : TextAlign.end,
            style: (head ? AppText.caption.copyWith(color: t.inkMuted) : AppText.label.copyWith(color: t.ink)).merge(AppText.tabular),
          ),
        );
    Widget line(List<String> cells, {bool head = false}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(children: [for (var i = 0; i < cells.length; i++) cell(cells[i], head: head, first: i == 0)]),
        );
    return Column(children: [line(header, head: true), for (final r in rows) line(r)]);
  }
}
