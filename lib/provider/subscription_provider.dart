import 'package:flutter/material.dart';

class SubscriptionProvider with ChangeNotifier {
  String _selectedSubscription = 'Premium'; // Default selection

  String get selectedSubscription => _selectedSubscription;

  void setSubscription(String subscription) {
    _selectedSubscription = subscription;
    notifyListeners();
  }
}
