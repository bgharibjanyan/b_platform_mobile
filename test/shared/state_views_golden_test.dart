import 'package:alchemist/alchemist.dart';
import 'package:b_platform_mobile/app/theme/app_theme.dart';
import 'package:b_platform_mobile/core/api/api_exception.dart';
import 'package:b_platform_mobile/core/l10n/l10n.dart';
import 'package:b_platform_mobile/shared/widgets/state_views.dart';
import 'package:flutter/material.dart';

Widget _frame(Widget child, double textScale) => Localizations(
  locale: const Locale('en'),
  delegates: AppLocalizations.localizationsDelegates,
  child: MediaQuery(
    data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
    child: SizedBox(width: 360, height: 360, child: Material(child: child)),
  ),
);

void main() {
  for (final scale in [1.0, 2.0]) {
    goldenTest(
      'shared state views at ${(scale * 100).round()}% text',
      fileName: 'state_views_${(scale * 100).round()}',
      builder: () => GoldenTestGroup(
        columns: 3,
        scenarioConstraints: const BoxConstraints(maxWidth: 360),
        children: [
          GoldenTestScenario(
            name: 'empty',
            child: _frame(const EmptyView(), scale),
          ),
          GoldenTestScenario(
            name: 'error',
            child: _frame(
              ErrorView(
                error: const ApiException(kind: ApiErrorKind.network),
                onRetry: () {},
              ),
              scale,
            ),
          ),
          GoldenTestScenario(
            name: 'loading',
            child: _frame(const LoadingView(), scale),
          ),
        ],
      ),
      pumpBeforeTest: (tester) => tester.pump(),
      pumpWidget: (tester, widget) => tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: widget,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
