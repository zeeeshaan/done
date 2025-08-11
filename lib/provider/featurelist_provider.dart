import 'package:flutter/material.dart';

class FeatureProvider with ChangeNotifier {
  bool _showFeatures = true;

  bool get showFeatures => _showFeatures;

  void toggleFeatures() {
    _showFeatures = !_showFeatures;
    notifyListeners();
  }
}
