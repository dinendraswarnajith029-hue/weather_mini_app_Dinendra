import 'dart:convert';

class CurrentWeather {
  final String cityName;
  final double temperature;
  final double feelsLike;
  final String description;
  final String iconCode;
  final int humidity;
  final double windSpeed;
  CurrentWeather({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
  });
  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    final main = json['main'];
    final weather = json['weather'][0];
    final wind = json['wind'];
    return CurrentWeather(
      cityName: json['name'] ?? '',
      temperature: (main['temp']).toDouble(),
      feelsLike: (main['feels_like']).toDouble(),
      description: weather['description'].toString().toUpperCase(),
      iconCode: weather['icon'],
      humidity: main['humidity'],
      windSpeed: (wind['speed']).toDouble(),
    );
  }
}

class DailyForecast {
  final DateTime dateTime;
  final double temperature;
  final String iconCode;
  DailyForecast({
    required this.dateTime,
    required this.temperature,
    required this.iconCode,
  });
  static List<DailyForecast> fromForecastJson(Map<String, dynamic> json) {
    return (json['list'] as List).take(8).map((item) {
      final main = item['main'];
      final weather = item['weather'][0];
      return DailyForecast(
        dateTime:
            DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000, isUtc: true)
                .toLocal(),
        temperature: (main['temp']).toDouble(),
        iconCode: weather['icon'],
      );
    }).toList();
  }
}

Map<String, dynamic> decodeJson(String body) => json.decode(body);
