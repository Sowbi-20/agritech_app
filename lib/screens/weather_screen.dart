// import 'package:flutter/material.dart';
// import '../services/weather_service.dart';
// import '../services/location_service.dart';
// import 'forecast_screen.dart';

// class WeatherScreen extends StatefulWidget {
//   const WeatherScreen({super.key});

//   @override
//   State<WeatherScreen> createState() => _WeatherScreenState();
// }

// class _WeatherScreenState extends State<WeatherScreen> {
//   final _weather = WeatherService();
//   final _location = LocationService();
//   final _cityCtrl = TextEditingController(text: "Coimbatore");

//   Map<String, dynamic>? _data;
//   bool _loading = false;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _load(); // initial load
//   }

//   Future<void> _load([String? city]) async {
//     setState(() { _loading = true; _error = null; });
//     final result = await _weather.fetchWeather((city ?? _cityCtrl.text).trim());
//     setState(() {
//       _data = result;
//       _loading = false;
//       if (result == null) _error = "Unable to load weather.";
//     });
//   }

//   Future<void> _useMyLocation() async {
//     setState(() { _loading = true; _error = null; });
//     final city = await _location.getCityName();
//     if (city == null) {
//       setState(() { _loading = false; _error = "Location unavailable (permission or GPS)."; });
//       return;
//     }
//     _cityCtrl.text = city;
//     await _load(city);
//   }

//   String _cropAdvice(double temp, int humidity) {
//     if (temp > 30 && humidity > 60) return "🌾 Good for Paddy, Sugarcane";
//     if (temp >= 20 && temp <= 26) return "🌽 Good for Wheat, Maize";
//     return "🥬 Try Vegetables (Tomato, Brinjal)";
//     // You can tune this later with more rules.
//   }

//   @override
//   Widget build(BuildContext context) {
//     final name = _data?['name'] ?? '';
//     final main = _data?['main'] as Map<String, dynamic>?;
//     final wind = _data?['wind'] as Map<String, dynamic>?;
//     final sys  = _data?['sys']  as Map<String, dynamic>?;
//     final weatherList = _data?['weather'] as List<dynamic>?;

//     final temp = main?['temp']?.toDouble();
//     final humidity = main?['humidity']?.toInt();
//     final desc = weatherList != null && weatherList.isNotEmpty
//         ? (weatherList[0]['description'] as String)
//         : '';

//     return Scaffold(
//       appBar: AppBar(title: const Text("Weather Insights 🌤️")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _cityCtrl,
//                     decoration: const InputDecoration(
//                       labelText: "Enter City",
//                       border: OutlineInputBorder(),
//                     ),
//                     onSubmitted: (v) => _load(v),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 IconButton(
//                   onPressed: () => _load(),
//                   icon: const Icon(Icons.search),
//                   tooltip: "Search",
//                 ),
//                 IconButton(
//                   onPressed: _useMyLocation,
//                   icon: const Icon(Icons.my_location),
//                   tooltip: "Use my location",
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),

//             if (_loading) const CircularProgressIndicator(),
//             if (!_loading && _error != null)
//               Text(_error!, style: const TextStyle(color: Colors.red)),

//             if (!_loading && _data != null) ...[
//               Card(
//                 elevation: 2,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       Text(
//                         name,
//                         style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         temp != null ? "${temp.toStringAsFixed(1)}°C" : "--",
//                         style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.blue),
//                       ),
//                       const SizedBox(height: 6),
//                       Text(desc, style: const TextStyle(fontStyle: FontStyle.italic)),
//                       const Divider(height: 24),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           Text("💧 Humidity: ${humidity ?? '--'}%"),
//                           Text("🌬 Wind: ${wind?['speed'] ?? '--'} m/s"),
//                         ],
//                       ),
//                       const SizedBox(height: 8),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           Text("🌅 ${sys?['sunrise'] != null ? DateTime.fromMillisecondsSinceEpoch(sys!['sunrise'] * 1000).toLocal().toString().substring(11,16) : '--'}"),
//                           Text("🌇 ${sys?['sunset']  != null ? DateTime.fromMillisecondsSinceEpoch(sys!['sunset']  * 1000).toLocal().toString().substring(11,16) : '--'}"),
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       if (temp != null && humidity != null)
//                         Text(_cropAdvice(temp, humidity), textAlign: TextAlign.center),
//                       const SizedBox(height: 8),
//                       const Text("🌱 Tip: Irrigate early morning to reduce evaporation."),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               SizedBox(
//                 width: double.infinity,
//                 child: FilledButton.tonal(
//                   onPressed: () {
//                     Navigator.of(context).push(
//                       MaterialPageRoute(
//                         builder: (_) => ForecastScreen(city: _cityCtrl.text.trim()),
//                       ),
//                     );
//                   },
//                   child: const Text("View 5-Day Forecast"),
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';
import 'forecast_screen.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _weather = WeatherService();
  final _location = LocationService();
  final _cityCtrl = TextEditingController(text: "Coimbatore");

  Map<String, dynamic>? _data;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load(); // initial load
  }

  Future<void> _load([String? city]) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final result = await _weather.fetchWeather((city ?? _cityCtrl.text).trim());
    setState(() {
      _data = result;
      _loading = false;
      if (result == null) _error = "Unable to load weather.";
    });
  }

  Future<void> _useMyLocation() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final city = await _location.getCityName();
    if (city == null) {
      setState(() {
        _loading = false;
        _error = "Location unavailable (permission or GPS).";
      });
      return;
    }
    _cityCtrl.text = city;
    await _load(city);
  }

  String _cropAdvice(double temp, int humidity) {
    if (temp > 30 && humidity > 60) return "🌾 Good for Paddy, Sugarcane";
    if (temp >= 20 && temp <= 26) return "🌽 Good for Wheat, Maize";
    return "🥬 Try Vegetables (Tomato, Brinjal)";
  }

  @override
  Widget build(BuildContext context) {
    final name = _data?['name'] ?? '';
    final main = _data?['main'] as Map<String, dynamic>?;
    final wind = _data?['wind'] as Map<String, dynamic>?;
    final sys = _data?['sys'] as Map<String, dynamic>?;
    final weatherList = _data?['weather'] as List<dynamic>?;

    final temp = main?['temp']?.toDouble();
    final humidity = main?['humidity']?.toInt();
    final desc = weatherList != null && weatherList.isNotEmpty
        ? (weatherList[0]['description'] as String)
        : '';

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather Insights 🌤️"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _cityCtrl,
                      decoration: const InputDecoration(
                        labelText: "Enter City",
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (v) => _load(v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                      onPressed: () => _load(), icon: const Icon(Icons.search)),
                  IconButton(
                      onPressed: _useMyLocation,
                      icon: const Icon(Icons.my_location)),
                ],
              ),
              const SizedBox(height: 16),
              if (_loading) const CircularProgressIndicator(),
              if (!_loading && _error != null)
                Text(_error!, style: const TextStyle(color: Colors.red)),
              if (!_loading && _data != null) ...[
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(name,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(
                          temp != null ? "${temp.toStringAsFixed(1)}°C" : "--",
                          style: const TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue),
                        ),
                        const SizedBox(height: 6),
                        Text(desc,
                            style: const TextStyle(
                                fontStyle: FontStyle.italic)),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("💧 Humidity: ${humidity ?? '--'}%"),
                            Text("🌬 Wind: ${wind?['speed'] ?? '--'} m/s"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                                "🌅 ${sys?['sunrise'] != null ? DateTime.fromMillisecondsSinceEpoch(sys!['sunrise'] * 1000).toLocal().toString().substring(11,16) : '--'}"),
                            Text(
                                "🌇 ${sys?['sunset'] != null ? DateTime.fromMillisecondsSinceEpoch(sys!['sunset'] * 1000).toLocal().toString().substring(11,16) : '--'}"),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (temp != null && humidity != null)
                          Text(_cropAdvice(temp, humidity),
                              textAlign: TextAlign.center),
                        const SizedBox(height: 8),
                        const Text(
                            "🌱 Tip: Irrigate early morning to reduce evaporation."),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.tonal(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) =>
                                ForecastScreen(city: _cityCtrl.text.trim())),
                      );
                    },
                    child: const Text("View 5-Day Forecast"),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
