import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/city_model.dart';
import '../providers/weather_provider.dart';
import '../widgets/dialogs.dart';

class FavoritesScreen extends StatelessWidget {
  final void Function(CityModel city) onSelect;

  const FavoritesScreen({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final favorites = provider.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite cities')),
      body: favorites.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite_border, size: 72, color: Colors.grey),
                    SizedBox(height: 12),
                    Text(
                      'No favorites yet.\nTap the heart on a city to save it.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final city = favorites[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.location_on, color: Colors.red),
                    title: Text(
                      city.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(city.country),
                    onTap: () => onSelect(city),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final p = context.read<WeatherProvider>();
                        final confirmed =
                            await confirmRemoveFavorite(context, city);
                        if (confirmed) p.removeFavorite(city);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
