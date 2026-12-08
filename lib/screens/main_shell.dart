import 'package:flutter/material.dart';

import '../models/city_model.dart';
import 'about_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';

/// Holds the BottomNavigationBar and the three main tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _homeKey = GlobalKey<HomeScreenState>();
  int _index = 0;

  void _openCity(CityModel city) {
    setState(() => _index = 0);
    _homeKey.currentState?.loadCity(city);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(key: _homeKey),
          FavoritesScreen(onSelect: _openCity),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
