import 'package:flutter/cupertino.dart';

class PaymentProvider with ChangeNotifier {
  String? _selectedMethod;

  String? get selectedMethod => _selectedMethod;

  void setSelectedMethod(String method) {
    if (_selectedMethod == method) {
      _selectedMethod = null;  // Deselect if it's already selected
    } else {
      _selectedMethod = method; // Otherwise, select the method
    }
    notifyListeners();
  }
}
