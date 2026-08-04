import 'package:flutter/material.dart';

/// لوحة ألوان مستوحاة من الفن البيزنطي وهوية كنيسة الروم الملكيين الكاثوليك
class AppColors {
  AppColors._();

  // الألوان الأساسية
  static const Color royalGold = Color(0xFFC9A227);
  static const Color royalGoldLight = Color(0xFFE4C766);
  static const Color deepRoyalBlue = Color(0xFF0B1F3A);
  static const Color royalBlue = Color(0xFF14315C);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color ivory = Color(0xFFFAF6EC);
  static const Color woodBrown = Color(0xFF6B4226);
  static const Color woodBrownLight = Color(0xFF8B5E3C);
  static const Color deepRed = Color(0xFF7A1F1F);

  // Light mode
  static const Color lightBackground = ivory;
  static const Color lightSurface = pureWhite;
  static const Color lightPrimary = deepRoyalBlue;
  static const Color lightSecondary = royalGold;
  static const Color lightAccent = deepRed;
  static const Color lightTextPrimary = Color(0xFF1C1C1C);
  static const Color lightTextSecondary = Color(0xFF5A5A5A);

  // Dark mode
  static const Color darkBackground = Color(0xFF0A1526);
  static const Color darkSurface = Color(0xFF122038);
  static const Color darkPrimary = royalGoldLight;
  static const Color darkSecondary = royalGold;
  static const Color darkAccent = Color(0xFFC24A4A);
  static const Color darkTextPrimary = Color(0xFFF3EEDF);
  static const Color darkTextSecondary = Color(0xFFB9B2A0);

  // تدرجات للزخارف البيزنطية العلوية
  static const List<Color> byzantineGoldGradient = [royalGold, royalGoldLight];
  static const List<Color> byzantineBlueGradient = [deepRoyalBlue, royalBlue];
}
