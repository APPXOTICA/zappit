import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zappit/core/firebase/browser_tabs_repository.dart';
import 'package:zappit/core/firebase/session_repository.dart';
import 'package:zappit/core/realtime/command_bus.dart';
import 'package:zappit/core/routes/app_routes.dart';
import 'package:zappit/core/storage/preferences.dart';
import 'package:zappit/core/theme/theme.dart';
import 'package:zappit/features/connection/connection_controller.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/features/tabs/presentation/pages/tabs_page.dart';
import 'package:zappit/generated/l10n.dart';
import 'package:zappit/protocol/messages.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/protocol/remote_command.dart';

/// The browser writes its tab list (Firestore) from `watch_tabs` until
/// `unwatch_tabs`: the Tabs page must send both as it comes and goes.
class _Bus implements CommandBus {
  final sent = <String>[];

  @override
  Future<Ack> send(RemoteCommand command, {CommandSource source = CommandSource.button, Duration timeout = CommandBus.defaultTimeout, bool handleErrors = true}) async {
    sent.add(command.fn);
    return Ack.local('', AckError.failed);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _browser = BrowserInstance(instanceId: 'i1', browserName: 'Safari', os: 'Mac');
const _online = ConnectionStatus(phase: ConnectionPhase.connected, selected: _browser, browsers: [_browser]);
const _offline = ConnectionStatus(phase: ConnectionPhase.noBrowser);

class _Status extends Notifier<ConnectionStatus> {
  @override
  ConnectionStatus build() => _online;

  void set(ConnectionStatus value) => state = value;
}

final _status = NotifierProvider<_Status, ConnectionStatus>(_Status.new);

void main() {
  late _Bus bus;
  late GoRouter router;
  late ProviderContainer container;
  late StreamController<BrowserTabsSnapshot?> tabs;

  Future<void> pumpApp(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    bus = _Bus();
    tabs = StreamController.broadcast();
    addTearDown(tabs.close);
    router = GoRouter(
      initialLocation: AppRoutes.remote,
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => shell,
          branches: [
            StatefulShellBranch(routes: [GoRoute(path: AppRoutes.remote, builder: (_, _) => const SizedBox())]),
            StatefulShellBranch(routes: [GoRoute(path: AppRoutes.tabs, builder: (_, _) => const TabsPage())]),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    container = ProviderContainer(overrides: <Override>[
      sharedPreferencesProvider.overrideWithValue(prefs),
      currentUidProvider.overrideWithValue('u'),
      connectionStatusProvider.overrideWith((ref) => ref.watch(_status)),
      targetProvider.overrideWithValue(null),
      commandBusProvider.overrideWithValue(bus),
      browserTabsProvider('i1').overrideWith((ref) => tabs.stream),
    ]);
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        theme: darkTheme,
        localizationsDelegates: const [S.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
        supportedLocales: S.delegate.supportedLocales,
      ),
    ));
    await tester.pump();
  }

  Future<void> go(WidgetTester tester, String path) async {
    router.go(path);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  Future<void> setStatus(WidgetTester tester, ConnectionStatus status) async {
    container.read(_status.notifier).set(status);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('leaving the Tabs page stops the list, coming back asks again', (tester) async {
    await pumpApp(tester);
    await go(tester, AppRoutes.tabs);
    expect(bus.sent, ['watch_tabs']);
    await go(tester, AppRoutes.remote);
    expect(bus.sent, ['watch_tabs', 'unwatch_tabs']);
    await go(tester, AppRoutes.tabs);
    expect(bus.sent, ['watch_tabs', 'unwatch_tabs', 'watch_tabs']);
  });

  testWidgets('a browser that restarted while the page was hidden is asked again', (tester) async {
    await pumpApp(tester);
    await go(tester, AppRoutes.tabs);
    await go(tester, AppRoutes.remote);
    await setStatus(tester, _offline);
    await setStatus(tester, _online);
    bus.sent.clear();
    await go(tester, AppRoutes.tabs);
    expect(bus.sent, ['watch_tabs']);
  });

  testWidgets('a browser that restarts while the page is open is asked again', (tester) async {
    await pumpApp(tester);
    await go(tester, AppRoutes.tabs);
    bus.sent.clear();
    await setStatus(tester, _offline);
    await setStatus(tester, _online);
    expect(bus.sent.last, 'watch_tabs');
  });

  testWidgets('a list deleted because another phone left is asked for again', (tester) async {
    await pumpApp(tester);
    await go(tester, AppRoutes.tabs);
    tabs.add(const BrowserTabsSnapshot(updatedAt: 0, tabs: []));
    await tester.pump();
    await tester.pump();
    bus.sent.clear();
    tabs.add(null);
    await tester.pump();
    await tester.pump();
    expect(bus.sent, ['watch_tabs']);
  });

  testWidgets('a full-screen page over the Tabs page stops the list', (tester) async {
    await pumpApp(tester);
    await go(tester, AppRoutes.tabs);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    unawaited(navigator.push(MaterialPageRoute<void>(builder: (_) => const SizedBox())));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(bus.sent, ['watch_tabs', 'unwatch_tabs']);
    navigator.pop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(bus.sent, ['watch_tabs', 'unwatch_tabs', 'watch_tabs']);
  });

  testWidgets('coming back shows the last list until the new one arrives', (tester) async {
    BrowserTabsSnapshot list(String title) => BrowserTabsSnapshot(updatedAt: 0, tabs: [BrowserTab(tabId: 1, windowId: 1, title: title)]);
    Future<void> receive(BrowserTabsSnapshot? value) async {
      tabs.add(value);
      await tester.pump();
      await tester.pump();
    }

    await pumpApp(tester);
    await go(tester, AppRoutes.tabs);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await receive(list('Old'));
    expect(find.text('Old'), findsOneWidget);
    await go(tester, AppRoutes.remote);
    await receive(null); // the browser deleted it
    await go(tester, AppRoutes.tabs);
    expect(find.text('Old'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await receive(list('New'));
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Old'), findsNothing);
  });
}
