import 'package:flutter/material.dart';
import 'package:waffar/core/style/app_colors.dart';

/// Centralized color palette used by the light/dark themes in `theme_maner.dart`.
/// Material widgets use the same brand colors as the rest of the app.
class ColorManager {
  ColorManager._();

  // ---- Brand ----
  static const Color primary = AppColors.primaryColor;
  static const Color lightPrimary = Color(0xFFEEDDF9);
  static const Color darkPrimary = AppColors.primaryDarkColor;
  static const Color secondary = AppColors.orangeColor;

  // ---- Neutrals ----
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9A9A9A);
  static const Color grey1 = Color(0xFF737477);
  static const Color grey2 = Color(0xFFC7C8CB);
  static const Color darkGrey = AppColors.darkTextColor;

  // ---- Dark mode surfaces ----
  static const Color darkBackgroundColor = Color(0xFF121212);

  // ---- Status ----
  static const Color error = Color(0xFFE61F34);
}
