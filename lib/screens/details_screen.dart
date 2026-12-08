import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/weather_model.dart';
import '../providers/weather_provider.dart';
import '../utils/weather_codes.dart';
import '../widgets/forecast_tile.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weather = ModalRoute.of(context)!.settings.arguments as WeatherModel;
    final provider = context.watch<WeatherProvider>();
    final info = weatherInfoFor(weather.code);

    return Scaffold(
      appBar: AppBar(
        title: Text('${weather.city.name} forecast'),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: info.colors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: Hero(
                tag: 'weather-${weather.city.key}',
                child: Image.asset(info.image, height: 150),
              ),
            ),
            Center(
              child: Text(
                provider.formatTemp(weather.temp),
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Center(
              child: Text(
                info.label,
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '7-day forecast',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < weather.daily.length; i++)
              ForecastTile(day: weather.daily[i], isToday: i == 0),
          ],
        ),
      ),
    );
  }
}
