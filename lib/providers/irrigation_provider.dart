import 'package:flutter/material.dart';

class IrrigationProvider extends ChangeNotifier {
  double _waterLevel = 50; // Example percentage
  double get waterLevel => _waterLevel;

  void updateWaterLevel(double newLevel) {
    _waterLevel = newLevel;
    notifyListeners();
  }
}
