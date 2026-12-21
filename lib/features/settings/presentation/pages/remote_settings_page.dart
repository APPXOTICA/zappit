import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/storage/user_settings_repository.dart';
import 'package:zappit/core/routes/app_routes.dart';
import 'package:zappit/core/utils/app_notice.dart';
import 'package:zappit/features/purchase/pro_preview.dart';
import 'package:zappit/features/remote/controllers/playback_math.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/shared/l10n/site_label.dart';

/// Remote settings (full-screen modal). General settings apply to every
/// remote; the section below is for the connected tab's service.
class RemoteSettingsPage extends ConsumerWidget {
  const RemoteSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final settings = ref.watch(userSettingsControllerProvider);
    final notifier = ref.read(userSettingsControllerProvider.notifier);
    final isPro = ref.watch(proAccessProvider);
    final target = ref.watch(targetProvider);
    final hasQuality = target?.has(Capability.quality) ?? false;

    final hasSite = target != null && target.site != Site.none && target.site != Site.generic;
    final general = <Widget>[
      _SectionHeader(S.of(context).generalSettings),
      const SizedBox(height: AppTokens.space6),
      _SubHeader(S.of(context).longPressSpeed),
      ZpSegmentedControl<double>(
        segments: [
          for (final r in UserSettings.holdSpeeds) ZpSegment(value: r, label: PlaybackMath.speedLabel(r), dimmed: !isPro && r != UserSettings.freeHoldSpeed),
        ],
        selected: isPro ? settings.holdSpeed : UserSettings.freeHoldSpeed,
        onChanged: (r) {
          if (!isPro && r != UserSettings.freeHoldSpeed) {
            context.push(AppRoutes.pro);
            return;
          }
          notifier.setHoldSpeed(r);
        },
      ),
      const SizedBox(height: AppTokens.space6),
      _SubHeader(S.of(context).abLoopCount),
      ZpSegmentedControl<int?>(
        segments: [
          for (final c in UserSettings.abLoopCounts) ZpSegment(value: c, label: c == null ? '∞' : '$c', dimmed: !isPro && c != UserSettings.freeAbLoopCount),
        ],
        selected: isPro ? settings.abLoopCount : UserSettings.freeAbLoopCount,
        onChanged: (c) {
          if (!isPro && c != UserSettings.freeAbLoopCount) {
            context.push(AppRoutes.pro);
            return;
          }
          notifier.setAbLoopCount(c);
        },
      ),
      const SizedBox(height: AppTokens.space6),
      _SubHeader(S.of(context).seekInterval),
      ZpSegmentedControl<int>(
        segments: [for (final s in UserSettings.seekIntervals) ZpSegment(value: s, label: '${s}s')],
        selected: settings.seekInterval,
        onChanged: notifier.setSeekInterval,
      ),
    ];
    final siteSection = <Widget>[
      if (hasSite) ...[
        _SectionHeader(S.of(context).siteSettings(target.site.label(S.of(context)))),
        const SizedBox(height: AppTokens.space6),
        if (hasQuality)
          const _QualitySection()
        else
          Text(
            S.of(context).noSiteSettings,
            textAlign: TextAlign.center,
            style: AppText.body.copyWith(color: t.inkMuted),
          ),
      ],
    ];
    final close = IconButton(
      tooltip: S.of(context).close,
      onPressed: () => Navigator.of(context).maybePop(),
      icon: Icon(Icons.close_rounded, color: t.ink, size: 30),
    );

    // Fold layout: general settings on the left, the site's on the right.
    if (context.isFold) {
      ListView column(List<Widget> children) => ListView(padding: const EdgeInsets.fromLTRB(0, AppTokens.space2, 0, AppTokens.space8), children: children);
      return Scaffold(
        backgroundColor: t.bgBase,
        body: SafeArea(
          left: false,
          right: false,
          child: Column(
            children: [
              // The page ignores the right inset (the panes place themselves),
              // but the X must keep clear of it: landscape status bar on
              // foldables.
              SafeArea(
                left: false,
                top: false,
                bottom: false,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(padding: const EdgeInsets.fromLTRB(0, AppTokens.space2, AppTokens.space2, 0), child: close),
                ),
              ),
              Expanded(
                child: FoldSplit(left: column(general), right: hasSite ? column(siteSection) : const SizedBox.shrink()),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: t.bgBase,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppTokens.contentMaxWidth + 32),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(padding: const EdgeInsets.fromLTRB(0, AppTokens.space2, AppTokens.space2, 0), child: close),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(AppTokens.space4, AppTokens.space2, AppTokens.space4, AppTokens.space8),
                    children: [
                      ...general,
                      if (hasSite) const SizedBox(height: AppTokens.space8),
                      ...siteSection,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: const EdgeInsets.only(bottom: AppTokens.space2),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.hairline)),
      ),
      child: Text(
        text.toUpperCase(),
        textAlign: TextAlign.center,
        style: AppText.section.copyWith(fontSize: 13, color: t.inkMuted),
      ),
    );
  }
}

class _SubHeader extends StatelessWidget {
  const _SubHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.space3),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppText.bodyStrong.copyWith(fontSize: 17, color: context.tokens.ink),
      ),
    );
  }
}

/// YouTube Video Quality. The list is read from the page each time the
/// settings open (it differs per video).
class _QualitySection extends ConsumerStatefulWidget {
  const _QualitySection();

  @override
  ConsumerState<_QualitySection> createState() => _QualitySectionState();
}

class _QualitySectionState extends ConsumerState<_QualitySection> {
  QualityList? _list;
  bool _loading = true;
  String? _pending;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final list = await ref.read(remoteControllerProvider).fetchQuality();
    if (!mounted) return;
    setState(() {
      _list = list;
      _loading = false;
    });
  }

  Future<void> _select(String id) async {
    setState(() => _pending = id);
    final ok = await ref.read(remoteControllerProvider).setQuality(id);
    if (!mounted) return;
    if (ok) {
      setState(() => _list = QualityList(items: _list!.items, current: id));
    } else {
      AppNotice.snack(getIt<S>().qualityNotChanged);
    }
    setState(() => _pending = null);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final list = _list;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SubHeader(S.of(context).videoQuality),
        if (_loading)
          Padding(
            padding: const EdgeInsets.all(AppTokens.space6),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: t.inkMuted)),
          )
        else if (list == null || list.items.isEmpty)
          Text(
            S.of(context).couldNotReadQuality,
            textAlign: TextAlign.center,
            style: AppText.body.copyWith(color: t.inkMuted),
          )
        else
          ZpGroup(
            children: [
              for (final item in list.items)
                ZpListRow(
                  title: _pending == item.id ? '${item.label} …' : item.label,
                  centered: true,
                  minHeight: 52,
                  selected: item.id == list.current,
                  onTap: _pending == null ? () => _select(item.id) : null,
                ),
            ],
          ),
      ],
    );
  }
}
