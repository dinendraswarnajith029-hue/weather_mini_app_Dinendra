import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings/settings_providers.dart';
import '../widgets/weather_card.dart';
import '../favourites/favourites_providers.dart';
import 'weather_providers.dart';
import 'forecast_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final weather = ref.watch(weatherProvider);
    final isMetric = ref.watch(settingsProvider).unit == TemperatureUnit.metric;
    final favouritesController = ref.read(favouritesProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text('SkyCast')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'City',
                prefixIcon: Icon(Icons.search),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (val) =>
                  ref.read(weatherProvider.notifier).load(val),
            ),
            const SizedBox(height: 16),
            if (weather.loading) const CircularProgressIndicator(),
            if (weather.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  weather.error!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            if (!weather.loading && weather.current != null)
              Column(
                children: [
                  WeatherCard(
                    weather: weather.current!,
                    metric: isMetric,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      final city = weather.current!.cityName;
                      favouritesController.addCity(city);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Added "$city" to favourites'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    icon: const Icon(Icons.favorite_border),
                    label: const Text('Add to favourites'),
                  ),

                  const SizedBox(height: 12),

                  // View forecast screen
                  ElevatedButton(
                    child: const Text("View Forecast"),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ForecastScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
