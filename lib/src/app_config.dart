import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1A73E8); // Azul Solidário
  static const Color secondary = Color(0xFF34A853); // Verde Esperança
  static const Color background = Color(0xFFF8F9FA);
  static const Color error = Color(0xFFD93025);
  static const Color textMain = Color(0xFF202124);
  static const Color textSub = Color(0xFF5F6368);
}

class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.textSub,
  );
}

class AppSpacing {
  static const double margin = 24.0;
  static const double element = 16.0;
}
