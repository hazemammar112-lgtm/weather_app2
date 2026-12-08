import 'package:flutter/material.dart';

import '../models/city_model.dart';

/// Shows an AlertDialog asking the user to confirm removing a favorite.
Future<bool> confirmRemoveFavorite(BuildContext context, CityModel city) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Remove from favorites?'),
      content: Text('Do you want to remove ${city.name} from your favorites?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Remove'),
        ),
      ],
    ),
  );
  return result ?? false;
}

void showMessage(ScaffoldMessengerState messenger, String text) {
  messenger
    ..clearSnackBars()
    ..showSnackBar(SnackBar(content: Text(text)));
}
