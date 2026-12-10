import 'package:flutter/animation.dart';
import 'package:flutter/painting.dart';

/// Design tokens transcribed from the website's `src/styles/tokens.css`.
/// This is the only Dart file allowed to hold raw colour or scale values.
abstract final class AppColors {
  static const Color paper = Color(0xFFF7F6F3);
  static const Color ink = Color(0xFF161526);
  static const Color inkSoft = Color(0xFF57566C);
  static const Color violet = Color(0xFF4D35AE);
  static const Color violetStrong = Color(0xFF301C68);
  static const Color violetTint = Color(0xFFEBE1FF);
  static const Color violetLine = Color(0xFFB9A9D7);
  static const Color violetHover = Color(0xFF805BC2);
  static const Color line = Color(0xFFDEDBE6);
  static const Color dark = Color(0xFF141127);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFEFEFEF);
  static const Color accent = Color(0xFFF6A98A);
  static const Color accentSoft = Color(0xFFFFD3BF);
  static const Color accentInk = Color(0xFF3A1730);
  static const Color focus = Color(0xFF775BF0);
  static const Color skeleton = Color(0xFFE9E5F0);
  static const Color skeletonShine = Color(0xFFF6F4F9);
  static const Color errorInk = Color(0xFF912E1D);
  static const Color errorSurface = Color(0xFFFFF2EC);
  static const Color errorLine = Color(0xFFEFC1B6);
  static const Color warningInk = Color(0xFF7A5B0C);
  static const Color warningSurface = Color(0xFFFDF3D8);
  static const Color shadow = Color(0xFF160D30);
}

/// `--space-*`: 4px steps.
abstract final class AppSpacing {
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;
  static const double s8 = 32;
  static const double s10 = 40;
  static const double s12 = 48;

  /// Minimum tap target (accessibility rule, 48dp).
  static const double minTapTarget = 48;
  static const double controlHeight = 50;
  static const double iconSize = 17;
}

/// `--radius-*`.
abstract final class AppRadii {
  static const double sm = 6;
  static const double md = 10;
  static const double lg = 16;
  static const double xl = 22;
  static const double full = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius fullAll = BorderRadius.all(Radius.circular(full));
}

/// `--font-size-*` in logical pixels (1rem = 16).
abstract final class AppFontSizes {
  static const double xxs = 10;
  static const double xs = 12;
  static const double sm = 13;
  static const double md = 14;
  static const double base = 16;
  static const double lg = 18;
  static const double xl = 20;
  static const double x2l = 22;
  static const double x3l = 24;
  static const double x4l = 32;
  static const double x5l = 44;

  static const double lineHeightTight = 1.15;
  static const double lineHeightSnug = 1.25;
  static const double lineHeightBody = 1.55;
}

/// `--duration-*` and `--ease-*`.
abstract final class AppMotion {
  static const Duration feedback = Duration(milliseconds: 120);
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration state = Duration(milliseconds: 350);
  static const Duration scene = Duration(milliseconds: 600);
  static const Duration skeletonDelay = Duration(milliseconds: 250);
  static const Duration skeletonShimmer = Duration(milliseconds: 1600);

  static const Curve standard = Cubic(.22, .65, .3, 1);
  static const Curve easeOut = Cubic(.22, 1, .36, 1);
  static const Curve easeInOut = Cubic(.45, 0, .55, 1);
}

/// Font families bundled in `pubspec.yaml`. Latin and Cyrillic come from
/// Noto Sans; Armenian falls back to Noto Sans Armenian.
abstract final class AppFonts {
  static const String primary = 'NotoSans';
  static const List<String> fallback = ['NotoSansArmenian'];
}
