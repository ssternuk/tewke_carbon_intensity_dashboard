import 'package:flutter/material.dart';

enum IntensityLevel {
  veryLow(Color(0xFF4CAF50), Icons.eco),
  low(Color(0xFF8BC34A), Icons.check_circle),
  moderate(Color(0xFFFFCA28), Icons.info_outline),
  high(Color(0xFFFF9800), Icons.warning_amber),
  veryHigh(Color(0xFFF44336), Icons.dangerous),
  unknown(Colors.grey, Icons.help_outline);

  final Color color;
  final IconData icon;
  const IntensityLevel(this.color, this.icon);

  static IntensityLevel fromString(String value) {
    switch (value.toLowerCase()) {
      case 'very low':
        return IntensityLevel.veryLow;
      case 'low':
        return IntensityLevel.low;
      case 'moderate':
        return IntensityLevel.moderate;
      case 'high':
        return IntensityLevel.high;
      case 'very high':
        return IntensityLevel.veryHigh;
      default:
        return IntensityLevel.unknown;
    }
  }
}
