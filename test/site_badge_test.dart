import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zappit/core/theme/theme.dart';
import 'package:zappit/generated/l10n.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';

/// Without a favicon the header shows the same letter as the tab list.
void main() {
  Future<void> pump(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(MaterialApp(
      theme: darkTheme,
      localizationsDelegates: const [S.delegate],
      home: Scaffold(body: child),
    ));
    await tester.pump();
    await tester.pump();
  }

  testWidgets('no favicon: the first letter of the domain, in both places', (tester) async {
    await pump(tester, const Column(children: [
      ZpSiteBadge(site: Site.generic, host: 'tving.com'),
      ZpTabRow(title: 'Home', host: 'tving.com', monogram: 'tving.com'),
    ]));
    expect(find.text('T'), findsNWidgets(2));
    expect(find.text('W'), findsNothing);
  });

  testWidgets('a favicon that fails to load: the first letter too', (tester) async {
    // Every request in a widget test gets a 400.
    await pump(tester, const ZpSiteBadge(site: Site.generic, host: 'tving.com', favIconUrl: 'https://tving.com/favicon.ico'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump();
    expect(find.text('T'), findsOneWidget);
  });

  testWidgets('no domain: "Web" with its W', (tester) async {
    await pump(tester, const ZpSiteBadge(site: Site.generic));
    expect(find.text('Web'), findsOneWidget);
    expect(find.text('W'), findsOneWidget);
  });
}
