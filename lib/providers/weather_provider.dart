import 'package:flutter/foundation.dart';

import '../models/city_model.dart';

class WeatherProvider extends ChangeNotifier {
  bool _useCelsius = true;
  final List<CityModel> _favorites = [];

  bool get useCelsius => _useCelsius;
  List<CityModel> get favorites => List.unmodifiable(_favorites);

  void toggleUnit() {
    _useCelsius = !_useCelsius;
    notifyListeners();
  }

  void setUseCelsius(bool value) {
    _useCelsius = value;
    notifyListeners();
  }

  String formatTemp(double celsius) {
    if (_useCelsius) return '${celsius.round()}°C';
    return '${(celsius * 9 / 5 + 32).round()}°F';
  }

  bool isFavorite(CityModel city) => _favorites.any((c) => c.key == city.key);

  void addFavorite(CityModel city) {
    if (isFavorite(city)) return;
    _favorites.add(city);
    notifyListeners();
  }

  void removeFavorite(CityModel city) {
    _favorites.removeWhere((c) => c.key == city.key);
    notifyListeners();
  }
}
