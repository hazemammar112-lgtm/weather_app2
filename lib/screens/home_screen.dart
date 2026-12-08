import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/city_model.dart';
import '../models/weather_model.dart';
import '../providers/weather_provider.dart';
import '../services/weather_service.dart';
import '../utils/weather_codes.dart';
import '../widgets/error_view.dart';
import '../widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final _service = WeatherService();
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  Future<WeatherModel> Function()? _loader;
  Future<WeatherModel>? _future;
  List<Color> _gradient = weatherInfoFor(-1).colors;

  @override
  void initState() {
    super.initState();
    _run(() => _service.getWeatherByName('Cairo'));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Starts loading (call inside setState when the screen is already built).
  void _run(Future<WeatherModel> Function() loader) {
    _loader = loader;
    _future = _load(loader);
  }

  Future<WeatherModel> _load(Future<WeatherModel> Function() loader) async {
    final weather = await loader();
    if (mounted) {
      setState(() => _gradient = weatherInfoFor(weather.code).colors);
    }
    return weather;
  }

  /// Called from the main shell when a favorite city is tapped.
  void loadCity(CityModel city) {
    setState(() => _run(() => _service.getWeather(city)));
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final name = _controller.text.trim();
    setState(() => _run(() => _service.getWeatherByName(name)));
  }

  void _retry() {
    final loader = _loader;
    if (loader == null) return;
    setState(() => _run(loader));
  }

  String? _validateCity(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter a city name';
    if (text.length < 2) return 'City name is too short';
    if (!RegExp(r"^[\p{L}\s.\-']+$", unicode: true).hasMatch(text)) {
      return 'Use letters only';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          Consumer<WeatherProvider>(
            builder: (context, provider, _) => TextButton(
              onPressed: provider.toggleUnit,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  provider.useCelsius ? '°C' : '°F',
                  key: ValueKey(provider.useCelsius),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 700),
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _gradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Form(
                  key: _formKey,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _controller,
                          validator: _validateCity,
                          textInputAction: TextInputAction.search,
                          onFieldSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            hintText: 'Search for a city',
                            prefixIcon: const Icon(Icons.location_city),
                            filled: true,
                            fillColor: Colors.white,
                            errorStyle: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: IconButton.filled(
                          onPressed: _submit,
                          icon: const Icon(Icons.search),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: FutureBuilder<WeatherModel>(
                  future: _future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }
                    if (snapshot.hasError) {
                      final error = snapshot.error;
                      return ErrorView(
                        message: error is WeatherException
                            ? error.message
                            : 'Something went wrong. Please try again.',
                        onRetry: _retry,
                      );
                    }
                    final weather = snapshot.data;
                    if (weather == null) return const SizedBox.shrink();
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: WeatherCard(weather: weather),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
