import 'package:firebase_auth/firebase_auth.dart';
import 'package:done/View/Home/drawer_screen/client_hub.dart';
import 'package:done/View/Home/drawer_screen/email_automation.dart';
import 'package:done/View/Home/drawer_screen/expenses.dart';
import 'package:done/View/Home/drawer_screen/invoices.dart';
import 'package:done/View/Home/drawer_screen/lead_generation.dart';
import 'package:done/View/Home/drawer_screen/map_pro.dart';
import 'package:done/View/Home/drawer_screen/services.dart';
import 'package:done/View/Home/drawer_screen/support.dart';
import 'package:done/View/Home/drawer_screen/terms_condition.dart';
import 'package:done/View/Home/drawer_screen/text_email_blast.dart';
import 'package:done/View/Home/drawer_screen/time_tracker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';

import '../Auth/login_screen.dart';
import '../View/Company Profile/subscription.dart';
import '../View/Home/drawer_screen/resources.dart';
import '../View/Home/home_screen.dart';

class DrawerProvider extends ChangeNotifier {
  final AdvancedDrawerController controller = AdvancedDrawerController();

  void toggleDrawer() {
    controller.showDrawer();
  }

  void closeDrawer() {
    controller.hideDrawer();
  }

  void navigateToHome(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void navigateToSettings(BuildContext context) {
    closeDrawer();
  }

  // Navigate to subscription screen
  void navigateToSubscription(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Subscription()),
    );
  }

  void navigateToClientHub(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const ClientHub()),
    );
  }

  // Navigate to services screen
  void navigateToService(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Services()),
    );
  }

  // Navigate to map pro
  void navigateToMapPro(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MapPro()),
    );
  }

  // Email automation
  void navigateToEmailAutomation(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const EmailAutomationScreen()),
    );
  }

  // Text and email blast
  void navigateToTextAndEmailBlast(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const TextAndEmailBlastScreen()),
    );
  }

  // Invoices
  void navigateToInvoices(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Invoices()),
    );
  }

  // Expenses
  void navigateToExpenses(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Expenses()),
    );
  }

  // Time tracker
  void navigateToTimeTracker(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const TimeTracker()),
    );
  }

  // Lead generation
  void navigateToLeadGeneration(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LeadGenerationScreen()),
    );
  }

  // Resources
  void navigateToResources(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Resources()),
    );
  }

  // Support
  void navigateToSupport(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const SupportScreen()),
    );
  }

  // Terms & Services
  void navigateToTermsCondition(BuildContext context) {
    closeDrawer();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LegalInformationScreen()),
    );
  }

  // Navigate back to login screen (now performs Firebase sign‐out first)
  void navigateToLogout(BuildContext context) async {
    closeDrawer();

    // ← ADDED: sign out the current user
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }
}
