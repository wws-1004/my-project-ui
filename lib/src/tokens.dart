// Generated from tokens.json by npm run generate. Do not edit.
// dart format off
import 'package:flutter/material.dart';

abstract final class AppColors {
  static const ink = Color(0xFF19223A);
  static const inkSoft = Color(0xFF788198);
  static const canvas = Color(0xFFF5F6FB);
  static const surface = Color(0xFFFFFFFF);
  static const line = Color(0xFFE9ECF4);
  static const cobalt = Color(0xFF6257E8);
  static const blueSoft = Color(0xFFEEEDFF);
  static const lime = Color(0xFF82E6D2);
  static const limeSoft = Color(0xFFE7F8F2);
  static const coral = Color(0xFFFA9677);
  static const coralSoft = Color(0xFFFFF0EB);
  static const success = Color(0xFF228B71);
  static const danger = Color(0xFFD95D63);
}

abstract final class AppMetrics {
  static const double cardRadius = 22;
  static const double cardPadding = 22;
  static const double cardShadowBlur = 22;
  static const double cardShadowY = 6;
  static const double buttonHeight = 52;
  static const double buttonRadius = 17;
  static const double buttonPaddingX = 16;
  static const double buttonIconSize = 18;
  static const double buttonGap = 10;
  static const double fieldRadius = 16;
  static const double fieldPaddingX = 18;
  static const double fieldPaddingY = 16;
  static const double fieldFocusWidth = 1.4;
  static const double searchRadius = 12;
  static const double searchHeight = 42;
  static const double searchPaddingX = 12;
  static const double searchPaddingY = 11;
  static const double searchFontSize = 13;
  static const double searchIconSize = 19;
  static const double tagRadius = 10;
  static const double tagPaddingX = 12;
  static const double tagPaddingY = 7;
  static const double tagFontSize = 11;
  static const double projectRadius = 16;
  static const double projectPadding = 16;
  static const double projectCompactPadding = 12;
  static const double sectionTop = 26;
  static const double sectionBottom = 16;
  static const double sectionGap = 7;
  static const double eyebrowFontSize = 10;
  static const double eyebrowSpacing = 1.4;
  static const double revealOffset = 16;
  static const double cardBorderOpacity = 0.7;
  static const double cardShadowOpacity = 0.025;
  static const double searchLineHeight = 1.35;
  static const double pressScale = 0.975;
}

abstract final class AppMotion {
  static const reveal = Duration(milliseconds: 420);
  static const press = Duration(milliseconds: 140);
}

abstract final class AppTypography {
  static const fontFamilyFallback = ['PingFang SC', 'Helvetica Neue', 'Arial'];
  static const textTheme = TextTheme(
    headlineLarge: TextStyle(
      color: AppColors.ink,
      fontSize: 32,
      height: 1.12,
      fontWeight: FontWeight.w800,
      letterSpacing: -1.2,
    ),
    headlineMedium: TextStyle(
      color: AppColors.ink,
      fontSize: 26,
      height: 1.18,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
    ),
    titleLarge: TextStyle(
      color: AppColors.ink,
      fontSize: 21,
      height: 1.3,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: TextStyle(
      color: AppColors.ink,
      fontSize: 16,
      height: 1.4,
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: TextStyle(
      color: AppColors.inkSoft,
      fontSize: 16,
      height: 1.65,
    ),
    bodyMedium: TextStyle(
      color: AppColors.inkSoft,
      fontSize: 14,
      height: 1.55,
    ),
  );
}

abstract final class ProjectPalette {
  static const darkMuted = Color(0xFFC1C8D8);
  static const _backgrounds = <String, Color>{
    'default': Color(0xFFEDF5F2),
    'canton365': Color(0xFFFFEFE9),
    'cantonOfficial': Color(0xFFEAF1FF),
    'underArmour': Color(0xFF252D42),
  };
  static const _dark = <String>{'underArmour'};

  static Color background(String theme) =>
      _backgrounds[theme] ?? _backgrounds['default']!;
  static bool isDark(String theme) => _dark.contains(theme);
}
// dart format on
