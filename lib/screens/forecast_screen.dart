// import 'package:flutter/material.dart';
// import '../services/weather_service.dart';

// class ForecastScreen extends StatefulWidget {
//   final String city;
//   const ForecastScreen({super.key, required this.city});

//   @override
//   State<ForecastScreen> createState() => _ForecastScreenState();
// }

// class _ForecastScreenState extends State<ForecastScreen> {
//   final _service = WeatherService();
//   List<dynamic>? _list;

//   @override
//   void initState() {
//     super.initState();
//     _load();
//   }

//   Future<void> _load() async {
//     final data = await _service.fetchForecast(widget.city);
//     setState(() => _list = data);
//   }

//   // Helper: pick one item per day (noon) so list is shorter
//   List<dynamic> _dailySamples(List<dynamic> raw) {
//     final Map<String, dynamic> byDay = {};
//     for (final item in raw) {
//       final dtTxt = item['dt_txt'] as String; // "2025-08-29 12:00:00"
//       if (dtTxt.contains("12:00:00")) {
//         final dayKey = dtTxt.substring(0, 10);
//         byDay[dayKey] = item;
//       }
//     }
//     // if noon not present (rare), fallback to every 8th (~24h)
//     if (byDay.isEmpty) {
//       for (int i = 0; i < raw.length; i += 8) {
//         byDay["$i"] = raw[i];
//       }
//     }
//     return byDay.values.toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final items = _list == null ? null : _dailySamples(_list!);

//     return Scaffold(
//       appBar: AppBar(title: Text("5-Day Forecast – ${widget.city}")),
//       body: _list == null
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.separated(
//               padding: const EdgeInsets.all(12),
//               itemCount: items!.length,
//               separatorBuilder: (_, __) => const SizedBox(height: 8),
//               itemBuilder: (_, i) {
//                 final it = items[i] as Map<String, dynamic>;
//                 final dt = DateTime.parse(it['dt_txt']);
//                 final main = it['main'];
//                 final temp = (main['temp'] as num).toDouble();
//                 final desc = it['weather'][0]['description'];
//                 return Card(
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//                   child: ListTile(
//                     leading: const Icon(Icons.cloud),
//                     title: Text("${dt.day}/${dt.month}/${dt.year}  ${dt.hour.toString().padLeft(2,'0')}:00"),
//                     subtitle: Text(desc),
//                     trailing: Text("${temp.toStringAsFixed(1)}°C"),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class ForecastScreen extends StatelessWidget {
  final String city;
  const ForecastScreen({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    final List<String> forecasts = [
      "Day 1 - Sunny, 32°C",
      "Day 2 - Cloudy, 29°C",
      "Day 3 - Rainy, 27°C",
      "Day 4 - Partly Cloudy, 30°C",
      "Day 5 - Thunderstorms, 26°C",
    ];

    return Scaffold(
      appBar: AppBar(title: Text("5-Day Forecast - $city"), backgroundColor: Colors.green),
      body: ListView.builder(
        itemCount: forecasts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(forecasts[index]),
            ),
          );
        },
      ),
    );
  }
}
