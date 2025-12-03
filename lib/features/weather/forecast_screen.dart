import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings/settings_providers.dart';
import '../widgets/forecast_chart.dart';
import 'weather_providers.dart';

class ForecastScreen extends ConsumerWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(weatherProvider);
    final isMetric = ref.watch(settingsProvider).unit == TemperatureUnit.metric;

    return Scaffold(
      appBar: AppBar(title: Text('Forecast (${state.city})')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: state.forecast.isEmpty
            ? const Center(child: Text('No forecast available'))
            : ForecastChart(data: state.forecast, metric: isMetric),
      ),
    );
  }
}
