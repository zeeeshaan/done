import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CompanyProfileProvider extends ChangeNotifier {
  bool _isProfileComplete = false;
  bool get isProfileComplete => _isProfileComplete;

  Future<void> checkIfProfileExists() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final doc = await FirebaseFirestore.instance.collection('company_profiles').doc(uid).get();
    _isProfileComplete = doc.exists;
    notifyListeners();
  }

  Future<void> saveCompanyProfile(Map<String, dynamic> profileData) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    await FirebaseFirestore.instance.collection('company_profiles').doc(uid).set(profileData);
    _isProfileComplete = true;
    notifyListeners();
  }

  Future<Map<String, dynamic>?> getCompanyProfile() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    final doc = await FirebaseFirestore.instance.collection('company_profiles').doc(uid).get();
    return doc.data();
  }
}
