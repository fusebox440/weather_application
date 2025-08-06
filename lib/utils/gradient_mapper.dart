import 'package:flutter/material.dart';

// This function returns a list of colors for a gradient based on the weather condition
List<Color> getGradientColors(String condition, bool isDay) {
  String lowerCondition = condition.toLowerCase();

  if (isDay) {
    if (lowerCondition.contains('clear')) {
      return [
        const Color(0xFF87CEEB), // Light Sky Blue
        const Color(0xFFE0FFFF), // Light Cyan
      ];
    } else if (lowerCondition.contains('clouds')) {
      return [
        const Color(0xFF94A5B6), // Grayish Blue
        const Color(0xFFC7D4DF), // Light Blue Gray
      ];
    } else if (lowerCondition.contains('rain') ||
        lowerCondition.contains('drizzle')) {
      return [
        const Color(0xFF4682B4), // Steel Blue
        const Color(0xFF708090), // Slate Gray
      ];
    } else if (lowerCondition.contains('snow')) {
      return [
        const Color(0xFFB0C4DE), // Light Steel Blue
        const Color(0xFFE6E6FA), // Lavender
      ];
    } else if (lowerCondition.contains('thunderstorm')) {
      return [
        const Color(0xFF483D8B), // Dark Slate Blue
        const Color(0xFF1E1E2F), // Very Dark Blue
      ];
    } else if (lowerCondition.contains('mist') ||
        lowerCondition.contains('fog') ||
        lowerCondition.contains('haze')) {
      return [
        const Color(0xFFB0C4DE), // Light Steel Blue
        const Color(0xFFD3D3D3), // Light Gray
      ];
    }
  } else { // Nighttime conditions
    if (lowerCondition.contains('clear')) {
      return [
        const Color(0xFF000033), // Deep Blue
        const Color(0xFF191970), // Midnight Blue
      ];
    } else if (lowerCondition.contains('clouds')) {
      return [
        const Color(0xFF2F4F4F), // Dark Slate Gray
        const Color(0xFF4F5B66), // Dark Gray
      ];
    } else if (lowerCondition.contains('rain') ||
        lowerCondition.contains('drizzle')) {
      return [
        const Color(0xFF1E3A5F), // Darker Steel Blue
        const Color(0xFF3C5E77), // Darker Slate Gray
      ];
    }
  }

  // Default gradient for unhandled conditions
  return [
    const Color(0xFF4682B4),
    const Color(0xFFB0C4DE),
  ];
}
