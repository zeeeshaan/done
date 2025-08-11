import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/drawer.dart';
import '../../../Widgets/custom_button.dart';
import '../../../consts/colors.dart';
import '../../../provider/drawer_provider.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);
    final media = MediaQuery.of(context).size;

    return DrawerWidget(
      controller: drawerProvider.controller,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColors.primaryOrange,
          title: const Text("Support", style: TextStyle(color: Colors.white)),
          leading: IconButton(
            color: Colors.white,
            icon: ValueListenableBuilder<AdvancedDrawerValue>(
              valueListenable: drawerProvider.controller,
              builder: (_, value, __) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Icon(
                    value.visible ? Icons.clear : Icons.menu,
                    key: ValueKey<bool>(value.visible),
                  ),
                );
              },
            ),
            onPressed: () => drawerProvider.toggleDrawer(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// "Need Help?" Header
              const Text(
                "Need Help?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              /// Introductory Paragraphs
              const Text(
                "Done For You Pros was built to help your service business run better! "
                    "If you have any questions about our products or services, please email us or setup a call.",
                style: TextStyle(fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 12),
              const Text(
                "Support Hours:\n"
                    "Monday–Friday: 9:00 AM – 11:00 PM ET\n"
                    "Weekends: Email Support Only",
                style: TextStyle(fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 24),

              /// Live Chat Support Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBE9E7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Live Chat Support",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Get instant help from our support team.",
                      style: TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 14),
                    CustomButton(
                      text: "Open Live Chat",
                      width: double.infinity,
                      onPressed: () {
                        // TODO: Navigate to live chat
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              /// Email Support Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBE9E7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Email Support",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Send us an email and we'll get back to you as soon as possible.",
                      style: TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        Icon(Icons.email, color: AppColors.primaryOrange),
                        SizedBox(width: 8),
                        Text(
                          "support@quoteiq.io",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.primaryOrange,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              /// Book a Video Call Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBE9E7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Book a Video Call",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Get instant help from our support team.",
                      style: TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 14),
                    CustomButton(
                      text: "Book a Call",
                      width: double.infinity,
                      onPressed: () {
                        // TODO: Navigate to scheduling screen
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
