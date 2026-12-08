import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/weather_model.dart';
import '../providers/weather_provider.dart';
import '../utils/weather_codes.dart';
import 'dialogs.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  Future<void> _toggleFavorite(BuildContext context) async {
    final provider = context.read<WeatherProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final city = weather.city;

    if (provider.isFavorite(city)) {
      final confirmed = await confirmRemoveFavorite(context, city);
      if (confirmed) {
        provider.removeFavorite(city);
        showMessage(messenger, '${city.name} removed from favorites');
      }
    } else {
      provider.addFavorite(city);
      showMessage(messenger, '${city.name} added to favorites');
    }
  }

  String _time(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final info = weatherInfoFor(weather.code);
    final isFav = provider.isFavorite(weather.city);
    final tempText = provider.formatTemp(weather.temp);
    final today = weather.daily.isNotEmpty ? weather.daily.first : null;

    return Card(
      elevation: 6,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Stack(
        children: [
          // Decorative big icon in the corner.
          Positioned(
            right: -30,
            top: -30,
            child: Icon(
              info.icon,
              size: 190,
              color: info.colors.first.withAlpha(35),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            weather.city.name,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(weather.city.country),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: isFav ? 'Remove from favorites' : 'Add to favorites',
                      onPressed: () => _toggleFavorite(context),
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          key: ValueKey(isFav),
                          color: Colors.red,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Hero(
                  tag: 'weather-${weather.city.key}',
                  child: Image.asset(info.image, height: 130),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: Text(
                    tempText,
                    key: ValueKey(tempText),
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(info.label, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _Stat(
                      icon: Icons.water_drop,
                      label: 'Humidity',
                      value: '${weather.humidity.round()}%',
                    ),
                    _Stat(
                      icon: Icons.air,
                      label: 'Wind',
                      value: '${weather.windSpeed.round()} km/h',
                    ),
                    if (today != null)
                      _Stat(
                        icon: Icons.thermostat,
                        label: 'High / Low',
                        value:
                            '${provider.formatTemp(today.maxTemp)} / ${provider.formatTemp(today.minTemp)}',
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Updated at ${_time(weather.updatedAt)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    '/details',
                    arguments: weather,
                  ),
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('7-day forecast'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _Stat({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 22),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
