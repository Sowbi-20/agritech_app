// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:hive/hive.dart';
// import 'api_keys.dart';

// class WeatherService {
//   final String base = "https://api.openweathermap.org/data/2.5";

//   Future<Map<String, dynamic>?> fetchWeather(String city) async {
//     final uri = Uri.parse("$base/weather?q=$city&appid=$openWeatherApiKey&units=metric");
//     final cache = Hive.box('weatherBox');

//     try {
//       final res = await http.get(uri);
//       if (res.statusCode == 200) {
//         final data = json.decode(res.body) as Map<String, dynamic>;
//         // cache by city and also store “lastWeather”
//         await cache.put(city.toLowerCase(), data);
//         await cache.put('lastWeather', data);
//         return data;
//       } else {
//         // fall back to cached city or lastWeather
//         return cache.get(city.toLowerCase()) ?? cache.get('lastWeather');
//       }
//     } catch (_) {
//       // offline / network issue → fallback
//       return cache.get(city.toLowerCase()) ?? cache.get('lastWeather');
//     }
//   }

//   Future<List<dynamic>?> fetchForecast(String city) async {
//     final uri = Uri.parse("$base/forecast?q=$city&appid=$openWeatherApiKey&units=metric");
//     final cache = Hive.box('forecastBox');

//     try {
//       final res = await http.get(uri);
//       if (res.statusCode == 200) {
//         final data = json.decode(res.body) as Map<String, dynamic>;
//         final list = data['list'] as List<dynamic>;
//         await cache.put(city.toLowerCase(), list);
//         await cache.put('lastForecast', list);
//         return list;
//       } else {
//         return cache.get(city.toLowerCase()) ?? cache.get('lastForecast');
//       }
//     } catch (_) {
//       return cache.get(city.toLowerCase()) ?? cache.get('lastForecast');
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  // Get your free API key from https://openweathermap.org/api
  final String apiKey = "10548caa14e0190010a8e6a8473e2da8";

  Future<Map<String, dynamic>?> fetchWeather(String city) async {
    try {
      final url = Uri.parse(
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric",
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        print("Weather API error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Weather fetch error: $e");
      return null;
    }
  }
}
