// SimpleWidget Design Tokens (Dart)
// Generated from design-tokens/tokens.json by scripts/build-tokens.mjs — DO NOT EDIT BY HAND.

import 'package:flutter/material.dart';

class SimpleWidgetTokens {
  // Colors
  static const Color defaultColor = Color(0xFFF0F0F0);
  static const Color primary = Color(0xFF2D5AF1);
  static const Color success = Color(0xFF52B35E);
  static const Color warning = Color(0xFFFCC202);
  static const Color danger = Color(0xFFFF0200);
  static const Color info = Color(0xFF909399);

  // Light colors
  static const Color lightDefault = Color(0xFFF9F9F9);
  static const Color lightPrimary = Color(0xFFE8EDFD);
  static const Color lightSuccess = Color(0xFFE8F5E6);
  static const Color lightWarning = Color(0xFFFEF9E0);
  static const Color lightDanger = Color(0xFFFFE8E8);
  static const Color lightInfo = Color(0xFFE8E8EF);

  // Text colors
  static const Color textDefault = Color(0xFF333333);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSuccess = Color(0xFF333333);
  static const Color textWarning = Color(0xFF333333);
  static const Color textDanger = Color(0xFF333333);
  static const Color textInfo = Color(0xFF333333);

  // Light text colors
  static const Color textLightDefault = Color(0xFF333333);
  static const Color textLightPrimary = Color(0xFF2D5AF1);
  static const Color textLightSuccess = Color(0xFF52B35E);
  static const Color textLightWarning = Color(0xFFFCC202);
  static const Color textLightDanger = Color(0xFFFF0200);
  static const Color textLightInfo = Color(0xFF909399);

  // Hover colors
  static const Color hoverDefault = Color(0xFFE0E0E0);
  static const Color hoverPrimary = Color(0xFF5D80F1);
  static const Color hoverSuccess = Color(0xFF72C773);
  static const Color hoverWarning = Color(0xFFFDD035);
  static const Color hoverDanger = Color(0xFFFF3333);
  static const Color hoverInfo = Color(0xFFA3A3AD);

  // Active colors
  static const Color activeDefault = Color(0xFFD0D0D0);
  static const Color activePrimary = Color(0xFF2846C9);
  static const Color activeSuccess = Color(0xFF429A4A);
  static const Color activeWarning = Color(0xFFE3B202);
  static const Color activeDanger = Color(0xFFE00200);
  static const Color activeInfo = Color(0xFF7878A1);

  // Sizes
  static const double sizeLarge = 40;
  static const double sizeMiddle = 35;
  static const double sizeSmall = 30;
  static const double sizeMini = 25;

  // Border radius
  static const double borderRadius = 2;

  // Font sizes
  static const double fontSizeLarge = 15;
  static const double fontSizeMiddle = 14;
  static const double fontSizeSmall = 13;
  static const double fontSizeMini = 12;

  static Color getColorByType(String type) {
    switch (type) {
      case 'primary':
        return primary;
      case 'success':
        return success;
      case 'warning':
        return warning;
      case 'danger':
        return danger;
      case 'info':
        return info;
      default:
        return defaultColor;
    }
  }

  static Color getLightColorByType(String type) {
    switch (type) {
      case 'primary':
        return lightPrimary;
      case 'success':
        return lightSuccess;
      case 'warning':
        return lightWarning;
      case 'danger':
        return lightDanger;
      case 'info':
        return lightInfo;
      default:
        return lightDefault;
    }
  }

  /// Returns the control height for a size name.
  static double getSizeByName(String name) {
    switch (name) {
      case 'large':
        return sizeLarge;
      case 'small':
        return sizeSmall;
      case 'mini':
        return sizeMini;
      default:
        return sizeMiddle;
    }
  }

  /// Returns the font size for a size name.
  static double getFontSizeByName(String name) {
    switch (name) {
      case 'large':
        return fontSizeLarge;
      case 'small':
        return fontSizeSmall;
      case 'mini':
        return fontSizeMini;
      default:
        return fontSizeMiddle;
    }
  }
}
