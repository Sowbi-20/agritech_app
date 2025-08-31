import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import 'api_keys.dart';

class WeatherService {
  final String base = "https://api.openweathermap.org/data/2.5";

  Future<Map<String, dynamic>?> fetchWeather(String city) async {
    final uri = Uri.parse("$base/weather?q=$city&appid=$openWeatherApiKey&units=metric");
    final cache = Hive.box('weatherBox');

    try {
      final res = await http.get(uri);
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as Map<String, dynamic>;
        // cache by city and also store “lastWeather”
        await cache.put(city.toLowerCase(), data);
        await cache.put('lastWeather', data);
        return data;
      } else {
        // fall back to cached city or lastWeather
        return cache.get(city.toLowerCase()) ?? cache.get('lastWeather');
      }
    } catch (_) {
      // offline / network issue → fallback
      return cache.get(city.toLowerCase()) ?? cache.get('lastWeather');
    }
  }

  Future<List<dynamic>?> fetchForecast(String city) async {
    final uri = Uri.parse("$base/forecast?q=$city&appid=$openWeatherApiKey&units=metric");
    final cache = Hive.box('forecastBox');

    try {
      final res = await http.get(uri);
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as Map<String, dynamic>;
        final list = data['list'] as List<dynamic>;
        await cache.put(city.toLowerCase(), list);
        await cache.put('lastForecast', list);
        return list;
      } else {
        return cache.get(city.toLowerCase()) ?? cache.get('lastForecast');
      }
    } catch (_) {
      return cache.get(city.toLowerCase()) ?? cache.get('lastForecast');
    }
  }
}
