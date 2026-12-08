import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/weather_model.dart';
import '../providers/weather_provider.dart';
import '../utils/weather_codes.dart';

class ForecastTile extends StatelessWidget {
  final DailyForecast day;
  final bool isToday;

  const ForecastTile({super.key, required this.day, this.isToday = false});

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final info = weatherInfoFor(day.code);
    final dayName = isToday ? 'Today' : _weekdays[day.date.weekday - 1];

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(info.icon, size: 34, color: info.colors.first),
        title: Text(
          dayName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${info.label} • ${day.date.day}/${day.date.month}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              provider.formatTemp(day.maxTemp),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              provider.formatTemp(day.minTemp),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
