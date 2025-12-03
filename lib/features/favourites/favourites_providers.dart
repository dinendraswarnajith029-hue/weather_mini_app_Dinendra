import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouritesController extends StateNotifier<List<String>> {
  FavouritesController() : super([]) {
    _load();
  }
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favs') ?? [];
    if (saved.isEmpty) {
      state = [
        'London',
        'Colombo',
        'New York',
      ];
      await _save();
    } else {
      state = saved;
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favs', state);
  }

  void addCity(String city) {
    final trimmed = city.trim();
    if (trimmed.isEmpty) return;
    if (!state.contains(trimmed)) {
      state = [...state, trimmed];
      _save();
    }
  }

  void updateCity(String oldCity, String newCity) {
    final trimmed = newCity.trim();
    if (trimmed.isEmpty) return;

    final idx = state.indexOf(oldCity);
    if (idx == -1) return;

    final list = [...state];
    list[idx] = trimmed;
    state = list;
    _save();
  }

  void removeCity(String city) {
    state = state.where((c) => c != city).toList();
    _save();
  }

  void clearAll() {
    state = [];
    _save();
  }
}

final favouritesProvider =
    StateNotifierProvider<FavouritesController, List<String>>(
  (ref) => FavouritesController(),
);
