import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// أنماط النصوص - تستخدم خط Cairo العربي الواضح
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _base({
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
  }) {
    return GoogleFonts.cairo(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static TextStyle displayLarge(Color color) =>
      _base(size: 28, weight: FontWeight.w700, color: color, height: 1.3);

  static TextStyle headline(Color color) =>
      _base(size: 20, weight: FontWeight.w700, color: color, height: 1.3);

  static TextStyle title(Color color) =>
      _base(size: 17, weight: FontWeight.w600, color: color, height: 1.4);

  static TextStyle body(Color color) =>
      _base(size: 15, weight: FontWeight.w400, color: color, height: 1.6);

  static TextStyle bodyBold(Color color) =>
      _base(size: 15, weight: FontWeight.w600, color: color, height: 1.6);

  static TextStyle caption(Color color) =>
      _base(size: 12, weight: FontWeight.w400, color: color, height: 1.4);

  static TextStyle button(Color color) =>
      _base(size: 15, weight: FontWeight.w700, color: color);

  static TextStyle verse(Color color) => GoogleFonts.cairo(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.italic,
        color: color,
        height: 1.7,
      );
}
