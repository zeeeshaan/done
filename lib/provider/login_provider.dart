import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginProvider extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _rememberMe = false;
  bool _obscurePassword = true;
  bool _isLoading = false;

  bool get rememberMe => _rememberMe;
  bool get obscurePassword => _obscurePassword;
  bool get isLoading => _isLoading;

  LoginProvider() {
    emailController.addListener(() => notifyListeners());
    passwordController.addListener(() => notifyListeners());
  }

  String get email => emailController.text.trim().toLowerCase();
  String get password => passwordController.text.trim();

  void setRememberMe(bool value) {
    _rememberMe = value;
    notifyListeners();
  }

  void toggleObscurePassword() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  Future<String?> login() async {
    if (email.isEmpty || password.isEmpty) {
      return "Email and password can't be empty.";
    }

    _isLoading = true;
    notifyListeners();

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _isLoading = false;
      notifyListeners();

      return null; // login successful
    } on FirebaseAuthException catch (e) {
      _isLoading = false;
      notifyListeners();

      if (e.code == 'user-not-found' || e.code == 'wrong-password') {
        return "Invalid email or password.";
      } else {
        return "Login failed. Please try again.";
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return "Login failed. Please try again.";
    }
  }

  // Example signup function (call when registering a new user)
  Future<String?> signup(String username) async {
    if (email.isEmpty || password.isEmpty || username.isEmpty) {
      return "Email, password and username can't be empty.";
    }

    _isLoading = true;
    notifyListeners();

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      // After successful signup, save extra user data to Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
        'uid': userCredential.user!.uid,
        'email': email,
        'username': username,
        'createdAt': DateTime.now(),
      });

      _isLoading = false;
      notifyListeners();

      return null; // signup success
    } on FirebaseAuthException catch (e) {
      _isLoading = false;
      notifyListeners();

      if (e.code == 'email-already-in-use') {
        return "This email is already registered.";
      } else if (e.code == 'weak-password') {
        return "Password is too weak.";
      } else {
        return "Signup failed. Please try again.";
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return "Signup failed. Please try again.";
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
