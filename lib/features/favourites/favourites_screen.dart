import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../weather/weather_providers.dart';
import '../settings/settings_providers.dart';
import '../favourites/favourites_providers.dart';

class FavouritesScreen extends ConsumerWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favs = ref.watch(favouritesProvider);
    final favsController = ref.read(favouritesProvider.notifier);
    final weatherController = ref.read(weatherProvider.notifier);
    final isMetric = ref.watch(settingsProvider).unit == TemperatureUnit.metric;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favourites'),
      ),
      body: favs.isEmpty
          ? const Center(child: Text('No favourites yet'))
          : ListView.separated(
              padding: const EdgeInsets.all(8),
              itemCount: favs.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final city = favs[index];

                return FutureBuilder(
                  future: weatherController.api.fetchCurrentWeather(
                    city,
                    metric: isMetric,
                  ),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const ListTile(title: Text("Loading weather..."));
                    }

                    final weather = snapshot.data!;
                    final unit = isMetric ? "°C" : "°F";

                    return ListTile(
                      leading: Image.network(
                        "https://openweathermap.org/img/wn/${weather.iconCode}@2x.png",
                        width: 45,
                        height: 45,
                      ),
                      title: Text(
                        "$city  •  ${weather.temperature.toStringAsFixed(1)}$unit",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        weather.description,
                        style: const TextStyle(fontSize: 13),
                      ),

                      // Tap to load weather for this city
                      onTap: () {
                        ref.read(weatherProvider.notifier).load(city);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Loading weather for "$city"...'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // EDIT (Update)
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () async {
                              final controller =
                                  TextEditingController(text: city);

                              final newName = await showDialog<String>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Rename favourite'),
                                  content: TextField(
                                    controller: controller,
                                    decoration: const InputDecoration(
                                      labelText: 'City name',
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx, null),
                                      child: const Text('Cancel'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () =>
                                          Navigator.pop(ctx, controller.text),
                                      child: const Text('Save'),
                                    ),
                                  ],
                                ),
                              );

                              if (newName != null &&
                                  newName.trim().isNotEmpty) {
                                favsController.updateCity(city, newName);
                              }
                            },
                          ),

                          // DELETE
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              favsController.removeCity(city);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),

      // ADD NEW FAVOURITE
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final textController = TextEditingController();

          final newCity = await showDialog<String>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Add favourite city'),
              content: TextField(
                controller: textController,
                decoration: const InputDecoration(
                  labelText: 'City name',
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, null),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, textController.text),
                  child: const Text('Add'),
                ),
              ],
            ),
          );

          if (newCity != null && newCity.trim().isNotEmpty) {
            favsController.addCity(newCity);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
