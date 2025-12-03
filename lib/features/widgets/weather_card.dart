import 'package:flutter/material.dart';
import 'package:weather_mini_app/core/models.dart';

class WeatherCard extends StatelessWidget {
  final CurrentWeather weather;
  final bool metric;

  const WeatherCard({super.key, required this.weather, required this.metric});

  @override
  Widget build(BuildContext context) {
    final unit = metric ? '°C' : '°F';

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(weather.cityName,
                style: Theme.of(context).textTheme.headlineMedium),
            Text('${weather.temperature.toStringAsFixed(1)}$unit',
                style: Theme.of(context).textTheme.displaySmall),
            Text('Feels like: ${weather.feelsLike}$unit'),
            Text(weather.description),
          ],
        ),
      ),
    );
  }
}
