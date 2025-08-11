import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class BusinessInfoProvider with ChangeNotifier {
  String _firstName = '';
  String _lastName = '';
  String _phone = '';
  bool _isLoading = false;

  String get firstName => _firstName;
  String get lastName => _lastName;
  String get phone => _phone;
  bool get isLoading => _isLoading;

  void updateFirstName(String value) {
    _firstName = value;
    notifyListeners();
  }

  void updateLastName(String value) {
    _lastName = value;
    notifyListeners();
  }

  void updatePhone(String value) {
    _phone = value;
    notifyListeners();
  }

  Future<String?> saveBusinessInfoToFirebase() async {
    if (_firstName.isEmpty || _lastName.isEmpty || _phone.isEmpty) {
      return 'All fields are required.';
    }

    try {
      _isLoading = true;
      notifyListeners();

      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return 'User not logged in.';

      await FirebaseFirestore.instance.collection('userProfiles').doc(uid).update({
        'businessFirstName': _firstName,
        'businessLastName': _lastName,
        'businessPhone': _phone,
      });

      return null; // success
    } catch (e) {
      return 'Error saving business info: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// ✅ Check if business info is already saved
  Future<bool> hasBusinessInfo() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;

    try {
      final doc = await FirebaseFirestore.instance.collection('userProfiles').doc(uid).get();

      if (!doc.exists) return false;

      final data = doc.data();
      return data != null &&
          data.containsKey('businessFirstName') &&
          data['businessFirstName'].toString().isNotEmpty &&
          data.containsKey('businessLastName') &&
          data['businessLastName'].toString().isNotEmpty &&
          data.containsKey('businessPhone') &&
          data['businessPhone'].toString().isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
