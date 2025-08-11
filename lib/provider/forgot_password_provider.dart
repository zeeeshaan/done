import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ForgotPasswordProvider extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();

  ForgotPasswordProvider() {
    emailController.addListener(() {
      _email = emailController.text.trim();
      notifyListeners();
    });
  }

  String _email = '';
  bool _isLoading = false;

  String get email => _email;
  bool get isLoading => _isLoading;

  void setEmail(String value) {
    _email = value.trim();
    notifyListeners();
  }

  void setLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  Future<String?> resetPassword() async {
    if (_email.isEmpty) {
      return "Email can't be empty.";
    }

    setLoading(true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: _email);
      setLoading(false);
      return null; // success
    } on FirebaseAuthException catch (e) {
      setLoading(false);
      switch (e.code) {
        case 'invalid-email':
          return "The email address is not valid.";
        case 'user-not-found':
          return "No user found with this email.";
        default:
          return "Failed to send reset email. Please try again.";
      }
    } catch (e) {
      setLoading(false);
      return "An unexpected error occurred.";
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
