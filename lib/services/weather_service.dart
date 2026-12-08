import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/city_model.dart';
import '../models/weather_model.dart';

class WeatherException implements Exception {
  final String message;
  WeatherException(this.message);

  @override
  String toString() => message;
}

class WeatherService {
  static const _geoHost = 'geocoding-api.open-meteo.com';
  static const _weatherHost = 'api.open-meteo.com';

  Future<Map<String, dynamic>> _getJson(Uri uri) async {
    final http.Response response;
    try {
      response = await http.get(uri).timeout(const Duration(seconds: 10));
    } catch (_) {
      throw WeatherException(
          'No internet connection. Please check your network and try again.');
    }
    if (response.statusCode != 200) {
      throw WeatherException('Server error (${response.statusCode}).');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<CityModel> searchCity(String name) async {
    final uri = Uri.https(_geoHost, '/v1/search', {
      'name': name,
      'count': '1',
      'language': 'en',
    });
    final data = await _getJson(uri);
    final results = data['results'] as List?;
    if (results == null || results.isEmpty) {
      throw WeatherException('City "$name" was not found.');
    }
    return CityModel.fromJson(results.first as Map<String, dynamic>);
  }

  Future<WeatherModel> getWeather(CityModel city) async {
    final uri = Uri.https(_weatherHost, '/v1/forecast', {
      'latitude': '${city.latitude}',
      'longitude': '${city.longitude}',
      'current': 'temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
      'forecast_days': '7',
      'timezone': 'auto',
    });
    final data = await _getJson(uri);
    try {
      return WeatherModel.fromJson(city, data);
    } catch (_) {
      throw WeatherException('Unexpected data received from the server.');
    }
  }

  Future<WeatherModel> getWeatherByName(String name) async {
    final city = await searchCity(name);
    return getWeather(city);
  }
}
