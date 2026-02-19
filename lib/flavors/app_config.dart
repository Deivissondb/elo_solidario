import 'package:flutter/material.dart';

abstract class AppConfig {
  String get appName;
  Color get primaryColor;
}

class EloSolidarioConfig implements AppConfig {
  @override
  String get appName => "Elo Solidário";

  @override
  Color get primaryColor => const Color(0xFF1A73E8); // Azul profissional
}
