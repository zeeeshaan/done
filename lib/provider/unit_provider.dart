// provider for select US imperial  / metric
import 'package:flutter/material.dart';

class UnitProvider extends ChangeNotifier {
  String _selectedUnit = 'US (Imperial)'; // Default unit

  String get selectedUnit => _selectedUnit;

  void setUnit(String unit) {
    _selectedUnit = unit;
    notifyListeners(); // Notify listeners to rebuild UI
  }
}