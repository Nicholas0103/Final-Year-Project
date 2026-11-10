import 'package:flutter/material.dart';

class AppColors {
  static const refreshIndicatorColor = Colors.white;
  static const refreshIndicatorBackgroundColor = Color(0xFF1E1E24);

  static const tierColors = [
    Color(0xFF35C98A),
    Color(0xFFFFB547),
    Color(0xFFFF5D68),
  ];

  static const tierPrimaryColors = [
    Color(0xFF41631B),
    Color(0xFF705500),
    Color(0xFF662424),
  ];

  static const tierSecondaryColors = [
    Color(0xFF153D2C),
    Color(0xFF57401D),
    Color(0xFF521D21),
  ];

  static const chartColors = [
    Color(0xFFf94144),
    Color(0xFFf3722c),
    Color(0xFFf8961e),
    Color(0xFFf9c74f),
    Color(0xFF90be6d),
    Color(0xFF43aa8b),
  ];


  static const displayColors = [
    Color(0xFFf94144),
    Color(0xFFf3722c),
    Color(0xFFf8961e),
    Color(0xFFf9c74f),
    Color(0xFF90be6d),
    Color(0xFF43aa8b),
  ];

  static Color heatColor(int level) => switch (level) {
    0 => const Color(0xFF421F1F),
    1 => const Color(0xFF6D2F30),
    2 => const Color(0xFF9B3E42),
    3 => const Color(0xFFCC4D55),
    _ => const Color(0xFFFF5D68),
  };
}
