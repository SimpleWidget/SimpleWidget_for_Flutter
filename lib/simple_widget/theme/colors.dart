import 'package:flutter/material.dart';

// BaseColor
const Color defaultColor = Color(0xFFF0F0F0);
const Color primary = Color(0xFF2D5AF1);
const Color success = Color(0xFF52B35E);
const Color warning = Color(0xFFFCC202);
const Color danger = Color(0xFFFF0200);
const Color info = Color(0xFF909399);

// FontColor
const Color fontDefault = Color(0xFF333333);
const Color fontPrimary = Color(0xFFFFFFFF);

// Size
const double large = 40.0;
const double middle = 35.0;
const double small = 30.0;
const double mini = 25.0;

// 基础圆角大小
const double basicRadiusSize = 2.0;

// Colors for button states
const Map<String, Color> buttonColors = {
  'default': defaultColor,
  'primary': primary,
  'success': success,
  'warning': warning,
  'danger': danger,
  'info': info,
};

const Map<String, Color> buttonTextColors = {
  'default': fontDefault,
  'primary': fontPrimary,
  'success': fontDefault,
  'warning': fontDefault,
  'danger': fontPrimary,
  'info': fontPrimary,
};