import 'package:http/http.dart' as http;
import 'constants.dart';
import 'models.dart';

class WeatherApiService {
  Future<CurrentWeather> fetchCurrentWeather(String city,
      {bool metric = true}) async {
    final url =
        '${AppConstants.baseUrl}/weather?q=$city&appid=${AppConstants.openWeatherApiKey}&units=${metric ? 'metric' : 'imperial'}';
    final res = await http.get(Uri.parse(url));
    if (res.statusCode != 200) {
      throw Exception('Error: ${res.body}');
    }
    return CurrentWeather.fromJson(decodeJson(res.body));
  }

  Future<List<DailyForecast>> fetchForecast(String city,
      {bool metric = true}) async {
    final url =
        '${AppConstants.baseUrl}/forecast?q=$city&appid=${AppConstants.openWeatherApiKey}&units=${metric ? 'metric' : 'imperial'}';
    final res = await http.get(Uri.parse(url));
    if (res.statusCode != 200) {
      throw Exception('Error: ${res.body}');
    }
    return DailyForecast.fromForecastJson(decodeJson(res.body));
  }
}
