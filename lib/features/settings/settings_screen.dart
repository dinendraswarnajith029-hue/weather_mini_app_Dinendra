import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMetric = ref.watch(settingsProvider).unit == TemperatureUnit.metric;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SwitchListTile(
        title: const Text("Use Metric Units (°C)"),
        value: isMetric,
        onChanged: (_) => ref.read(settingsProvider.notifier).toggle(),
      ),
    );
  }
}
