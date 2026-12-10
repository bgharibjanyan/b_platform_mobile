import 'package:flutter/material.dart';

import 'app_tokens.dart';

/// The single Material 3 theme for the app (the website has no dark mode).
abstract final class AppTheme {
  static ThemeData light() {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.violet,
      onPrimary: AppColors.surface,
      primaryContainer: AppColors.violetTint,
      onPrimaryContainer: AppColors.violetStrong,
      secondary: AppColors.accent,
      onSecondary: AppColors.accentInk,
      secondaryContainer: AppColors.accentSoft,
      onSecondaryContainer: AppColors.accentInk,
      error: AppColors.errorInk,
      onError: AppColors.surface,
      errorContainer: AppColors.errorSurface,
      onErrorContainer: AppColors.errorInk,
      surface: AppColors.paper,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkSoft,
      surfaceContainerLowest: AppColors.surface,
      surfaceContainerLow: AppColors.surface,
      surfaceContainer: AppColors.surface,
      surfaceContainerHigh: AppColors.surfaceMuted,
      outline: AppColors.violetLine,
      outlineVariant: AppColors.line,
      shadow: AppColors.shadow,
      inverseSurface: AppColors.dark,
      onInverseSurface: AppColors.paper,
    );
    final textTheme = _textTheme(scheme);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.paper,
      fontFamily: AppFonts.primary,
      fontFamilyFallback: AppFonts.fallback,
      textTheme: textTheme,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.violetTint,
        height: 64,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadii.lgAll,
          side: BorderSide(color: AppColors.line),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTapTarget,
            AppSpacing.controlHeight,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadii.fullAll),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTapTarget,
            AppSpacing.controlHeight,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadii.fullAll),
          side: const BorderSide(color: AppColors.violetLine),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: AppColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadii.mdAll,
          borderSide: BorderSide(color: AppColors.focus, width: 2),
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.line, space: 1),
    );
  }

  static TextTheme _textTheme(ColorScheme scheme) {
    TextStyle style(double size, FontWeight weight, double height) => TextStyle(
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: scheme.onSurface,
    );
    const bold = FontWeight.w700;
    const regular = FontWeight.w400;
    return TextTheme(
      displayLarge: style(AppFontSizes.x5l, bold, AppFontSizes.lineHeightTight),
      displayMedium: style(
        AppFontSizes.x4l,
        bold,
        AppFontSizes.lineHeightTight,
      ),
      headlineLarge: style(AppFontSizes.x3l, bold, AppFontSizes.lineHeightSnug),
      headlineMedium: style(
        AppFontSizes.x2l,
        bold,
        AppFontSizes.lineHeightSnug,
      ),
      headlineSmall: style(AppFontSizes.xl, bold, AppFontSizes.lineHeightSnug),
      titleLarge: style(AppFontSizes.lg, bold, AppFontSizes.lineHeightSnug),
      titleMedium: style(AppFontSizes.base, bold, AppFontSizes.lineHeightSnug),
      titleSmall: style(AppFontSizes.md, bold, AppFontSizes.lineHeightSnug),
      bodyLarge: style(AppFontSizes.base, regular, AppFontSizes.lineHeightBody),
      bodyMedium: style(AppFontSizes.md, regular, AppFontSizes.lineHeightBody),
      bodySmall: style(AppFontSizes.sm, regular, AppFontSizes.lineHeightBody),
      labelLarge: style(AppFontSizes.md, bold, AppFontSizes.lineHeightSnug),
      labelMedium: style(AppFontSizes.xs, bold, AppFontSizes.lineHeightSnug),
      labelSmall: style(AppFontSizes.xxs, bold, AppFontSizes.lineHeightSnug),
    );
  }
}
