import 'package:flutter/material.dart';

/// Visual info for a WMO weather code (the codes Open-Meteo returns).
class WeatherInfo {
  final String label;
  final IconData icon;
  final String image;
  final List<Color> colors;

  const WeatherInfo(this.label, this.icon, this.image, this.colors);
}

WeatherInfo weatherInfoFor(int code) {
  if (code == 0 || code == 1) {
    return const WeatherInfo(
      'Clear sky',
      Icons.wb_sunny,
      'assets/images/clear.png',
      [Color(0xFFF57C00), Color(0xFFFFA726)],
    );
  }
  if (code == 2 || code == 3) {
    return WeatherInfo(
      code == 2 ? 'Partly cloudy' : 'Overcast',
      Icons.wb_cloudy,
      'assets/images/cloudy.png',
      const [Color(0xFF546E7A), Color(0xFF90A4AE)],
    );
  }
  if (code == 45 || code == 48) {
    return const WeatherInfo(
      'Fog',
      Icons.blur_on,
      'assets/images/cloudy.png',
      [Color(0xFF607D8B), Color(0xFFA1B3BC)],
    );
  }
  if (code >= 51 && code <= 57) {
    return const WeatherInfo(
      'Drizzle',
      Icons.grain,
      'assets/images/rainy.png',
      [Color(0xFF1976D2), Color(0xFF64B5F6)],
    );
  }
  if ((code >= 61 && code <= 67) || (code >= 80 && code <= 82)) {
    return const WeatherInfo(
      'Rain',
      Icons.water_drop,
      'assets/images/rainy.png',
      [Color(0xFF1565C0), Color(0xFF42A5F5)],
    );
  }
  if ((code >= 71 && code <= 77) || code == 85 || code == 86) {
    return const WeatherInfo(
      'Snow',
      Icons.ac_unit,
      'assets/images/snow.png',
      [Color(0xFF0288D1), Color(0xFF81D4FA)],
    );
  }
  if (code >= 95 && code <= 99) {
    return const WeatherInfo(
      'Thunderstorm',
      Icons.flash_on,
      'assets/images/thunderstorm.png',
      [Color(0xFF4527A0), Color(0xFF7E57C2)],
    );
  }
  // Default (also used before any data is loaded).
  return const WeatherInfo(
    'Unknown',
    Icons.wb_cloudy,
    'assets/images/clear.png',
    [Color(0xFF1976D2), Color(0xFF64B5F6)],
  );
}
