// // import 'package:flutter/material.dart';
// // import 'package:hive_flutter/hive_flutter.dart';
// // import 'screens/weather_screen.dart';

// // Future<void> main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await Hive.initFlutter();
// //   await Hive.openBox('weatherBox');   // cache for current weather
// //   await Hive.openBox('forecastBox');  // cache for forecast
// //   runApp(const AgritechApp());
// // }

// // class AgritechApp extends StatelessWidget {
// //   const AgritechApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: 'Agritech App',
// //       theme: ThemeData(
// //         colorSchemeSeed: Colors.green,
// //         useMaterial3: true,
// //       ),
// //       home: const WeatherScreen(),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'screens/splash_screen.dart';
// import 'screens/dashboard_screen.dart';
// import 'screens/weather_screen.dart';
// import 'screens/irrigation_screen.dart';
// import 'screens/profile_screen.dart';

// void main() {
//   runApp(const AgritechApp());
// }

// class AgritechApp extends StatelessWidget {
//   const AgritechApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: "Agritech App",
//       theme: ThemeData(
//         primarySwatch: Colors.green,
//         scaffoldBackgroundColor: Colors.green.shade50,
//       ),
//       initialRoute: '/splash',
//       routes: {
//         '/splash': (context) => const SplashScreen(),
//         '/dashboard': (context) => const DashboardScreen(),
//         '/weather': (context) => const WeatherScreen(),
//         '/irrigation': (context) => const IrrigationScreen(),
//         '/profile': (context) => const ProfileScreen(),
//         // 🚨 Removed '/forecast' because it needs a `city` argument
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'screens/weather_screen.dart';
import 'screens/irrigation_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgriAssist',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    WeatherScreen(),
    IrrigationScreen(),
    ProfileScreen(),
  ];

  final List<String> _titles = [
    "Weather",
    "Irrigation",
    "Profile",
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        backgroundColor: Colors.green,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: "Weather",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop),
            label: "Irrigation",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
