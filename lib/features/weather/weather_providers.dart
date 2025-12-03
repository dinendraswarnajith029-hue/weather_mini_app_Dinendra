import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_mini_app/core/weather_api_service.dart';
import 'package:weather_mini_app/core/models.dart';
import 'package:weather_mini_app/core/constants.dart';
import '../../features/settings/settings_providers.dart';

class WeatherState {
  final bool loading;
  final CurrentWeather? current;
  final List<DailyForecast> forecast;
  final String city;
  final String? error;
  WeatherState({
    required this.loading,
    required this.current,
    required this.forecast,
    required this.city,
    this.error,
  });
  WeatherState copyWith({
    bool? loading,
    CurrentWeather? current,
    List<DailyForecast>? forecast,
    String? city,
    String? error,
  }) =>
      WeatherState(
        loading: loading ?? this.loading,
        current: current ?? this.current,
        forecast: forecast ?? this.forecast,
        city: city ?? this.city,
        error: error,
      );
  factory WeatherState.initial() => WeatherState(
        loading: false,
        current: null,
        forecast: [],
        city: AppConstants.defaultCity,
      );
}

class WeatherController extends StateNotifier<WeatherState> {
  final Ref ref;
  final WeatherApiService api;

  WeatherController(this.ref, this.api) : super(WeatherState.initial()) {
    load(state.city);
  }
  Future<void> load(String city) async {
    final metric = ref.read(settingsProvider).unit == TemperatureUnit.metric;
    state = state.copyWith(loading: true, city: city, error: null);
    try {
      final current = await api.fetchCurrentWeather(city, metric: metric);
      final forecast = await api.fetchForecast(city, metric: metric);
      state = state.copyWith(
        loading: false,
        current: current,
        forecast: forecast,
      );
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }
}

final weatherProvider = StateNotifierProvider<WeatherController, WeatherState>((
  ref,
) {
  return WeatherController(ref, WeatherApiService());
});
