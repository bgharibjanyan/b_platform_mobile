import 'package:b_platform_mobile/core/l10n/locale_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets('shows five tabs and switches between them', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();

    for (final label in ['Home', 'Companies', 'Jobs', 'About', 'Profile']) {
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(label),
        ),
        findsOneWidget,
      );
    }

    await tester.tap(find.text('Jobs'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Jobs'), findsOneWidget);
  });

  testWidgets('switching language updates the UI live and is saved', (
    tester,
  ) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Հայերեն'));
    await tester.pumpAndSettle();

    expect(find.text('Աշխատանք'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(LocaleController.storageKey), 'hy');
  });

  testWidgets('restores the saved language on start', (tester) async {
    await tester.pumpWidget(
      await buildTestApp(prefs: {LocaleController.storageKey: 'ru'}),
    );
    await tester.pumpAndSettle();
    expect(find.text('Вакансии'), findsOneWidget);
  });

  testWidgets('shows the offline banner when offline', (tester) async {
    await tester.pumpWidget(await buildTestApp(offline: true));
    await tester.pumpAndSettle();
    expect(find.textContaining("You're offline"), findsOneWidget);
  });
}
