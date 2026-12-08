import 'city_model.dart';

class DailyForecast {
  final DateTime date;
  final int code;
  final double maxTemp;
  final double minTemp;

  const DailyForecast({
    required this.date,
    required this.code,
    required this.maxTemp,
    required this.minTemp,
  });
}

class WeatherModel {
  final CityModel city;
  final double temp;
  final double humidity;
  final double windSpeed;
  final int code;
  final DateTime updatedAt;
  final List<DailyForecast> daily;

  const WeatherModel({
    required this.city,
    required this.temp,
    required this.humidity,
    required this.windSpeed,
    required this.code,
    required this.updatedAt,
    required this.daily,
  });

  factory WeatherModel.fromJson(CityModel city, Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final dailyJson = json['daily'] as Map<String, dynamic>;

    final times = dailyJson['time'] as List;
    final codes = dailyJson['weather_code'] as List;
    final maxs = dailyJson['temperature_2m_max'] as List;
    final mins = dailyJson['temperature_2m_min'] as List;

    final forecasts = <DailyForecast>[];
    for (var i = 0; i < times.length; i++) {
      forecasts.add(DailyForecast(
        date: DateTime.parse(times[i] as String),
        code: (codes[i] as num).toInt(),
        maxTemp: (maxs[i] as num).toDouble(),
        minTemp: (mins[i] as num).toDouble(),
      ));
    }

    return WeatherModel(
      city: city,
      temp: (current['temperature_2m'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).toDouble(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      code: (current['weather_code'] as num).toInt(),
      updatedAt: DateTime.parse(current['time'] as String),
      daily: forecasts,
    );
  }
}
