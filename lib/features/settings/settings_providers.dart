import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum TemperatureUnit { metric, imperial }

class SettingsState {
  final TemperatureUnit unit;
  SettingsState(this.unit);
}

class SettingsController extends StateNotifier<SettingsState> {
  SettingsController() : super(SettingsState(TemperatureUnit.metric)) {
    load();
  }
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('unit');
    if (saved == 'imperial') {
      state = SettingsState(TemperatureUnit.imperial);
    }
  }

  Future<void> toggle() async {
    final prefs = await SharedPreferences.getInstance();

    if (state.unit == TemperatureUnit.metric) {
      state = SettingsState(TemperatureUnit.imperial);
      prefs.setString('unit', 'imperial');
    } else {
      state = SettingsState(TemperatureUnit.metric);
      prefs.setString('unit', 'metric');
    }
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsController, SettingsState>(
        (_) => SettingsController());
