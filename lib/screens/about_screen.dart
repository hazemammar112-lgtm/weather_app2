import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/weather_provider.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings & About')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('Use Celsius (°C)'),
              subtitle: const Text('Turn off to show Fahrenheit (°F)'),
              secondary: const Icon(Icons.thermostat),
              value: provider.useCelsius,
              onChanged: provider.setUseCelsius,
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weather App',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Search any city in the world, see its current weather, '
                    'a 7-day forecast, and save your favorite cities.',
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Weather data by Open-Meteo.com (free API, no key needed).',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Team',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  // TODO: replace with the real full names of the team.
                  Text('• Student 1 full name'),
                  Text('• Student 2 full name'),
                  Text('• Student 3 full name'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
