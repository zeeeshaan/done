import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AboutProvider extends ChangeNotifier {
  String firstName = '';
  String lastName = '';
  String country = '';
  String phoneNumber = '';
  bool isLoading = false;

  void updateFirstName(String value) {
    firstName = value;
    notifyListeners();
  }

  void updateLastName(String value) {
    lastName = value;
    notifyListeners();
  }

  void updateCountry(String value) {
    country = value;
    notifyListeners();
  }

  void updatePhoneNumber(String value) {
    phoneNumber = value;
    notifyListeners();
  }

  Future<String?> saveUserDataToFirebase() async {
    if (firstName.isEmpty || lastName.isEmpty || country.isEmpty || phoneNumber.isEmpty) {
      return 'All fields are required.';
    }

    try {
      isLoading = true;
      notifyListeners();

      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return 'User not logged in.';

      await FirebaseFirestore.instance.collection('userProfiles').doc(uid).set({
        'firstName': firstName,
        'lastName': lastName,
        'country': country,
        'phoneNumber': phoneNumber,
        'timestamp': FieldValue.serverTimestamp(),
      });

      return null; // success
    } catch (e) {
      return 'Failed to save data: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// ✅ Check if user data already exists
  Future<bool> hasUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;

    try {
      final doc = await FirebaseFirestore.instance.collection('userProfiles').doc(uid).get();
      if (!doc.exists) return false;

      final data = doc.data();
      return data != null &&
          data.containsKey('firstName') &&
          data['firstName'].toString().isNotEmpty &&
          data.containsKey('lastName') &&
          data['lastName'].toString().isNotEmpty &&
          data.containsKey('country') &&
          data['country'].toString().isNotEmpty &&
          data.containsKey('phoneNumber') &&
          data['phoneNumber'].toString().isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
