import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../services/api_keys.dart';

class WeatherProvider extends ChangeNotifier {
  String _temperature = "--°C";
  String _condition = "Loading...";
  String _city = "";
  int _humidity = 0;

  String get temperature => _temperature;
  String get condition => _condition;
  String get city => _city;
  int get humidity => _humidity;

  Future<void> fetchWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$openWeatherApiKey&units=metric";

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _temperature = "${data['main']['temp']}°C";
        _condition = data['weather'][0]['main'];
        _city = data['name'];
        _humidity = data['main']['humidity'];
      } else {
        _condition = "Error";
      }
    } catch (e) {
      _condition = "Failed";
    }
    notifyListeners();
  }
}
