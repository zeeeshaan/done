import 'package:done/View/Verification%20Screens/about_business.dart';
import 'package:done/Widgets/custom_text_field.dart';
import 'package:done/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Widgets/loading-indicator.dart';
import '../../Widgets/toast_message.dart';
import '../../provider/about_provider.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final isPortrait = media.height > media.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 160),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30.0),
                    child: SizedBox(
                      height: media.height * 0.16,
                      width: media.width * 0.7,
                      child: Image.asset(
                        'assets/logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "Tell us about yourself",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "We will use your name and number to setup\nyour account and personalize your\nexperience",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(height: 40),

                // First and Last Name Fields
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Consumer<AboutProvider>(
                          builder: (_, provider, __) => CustomTextField(
                            hintText: 'First Name',
                            prefixIcon: Icons.person,
                            onChanged: provider.updateFirstName,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Consumer<AboutProvider>(
                          builder: (_, provider, __) => CustomTextField(
                            hintText: 'Last Name',
                            prefixIcon: Icons.person_2_outlined,
                            onChanged: provider.updateLastName,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Country Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Consumer<AboutProvider>(
                    builder: (_, provider, __) => CustomTextField(
                      hintText: 'Choose country',
                      prefixIcon: Icons.map_outlined,
                      onChanged: provider.updateCountry,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Phone Number Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Consumer<AboutProvider>(
                    builder: (_, provider, __) => CustomTextField(
                      hintText: 'Phone number',
                      prefixIcon: Icons.call,
                      onChanged: provider.updatePhoneNumber,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom fixed container
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: isPortrait ? 150 : 120,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              decoration: const BoxDecoration(
                color: AppColors.primaryOrange,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      'Previous',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),

                  // Next button with loading and logic
                  Consumer<AboutProvider>(
                    builder: (context, provider, _) {
                      return InkWell(
                        onTap: provider.isLoading
                            ? null
                            : () async {
                          FocusScope.of(context).unfocus();
                          final error = await provider.saveUserDataToFirebase();

                          if (error == null) {
                            showToast(context, "Profile info saved", isError: false);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const AboutBusiness()),
                            );
                          } else {
                            showToast(context, error, isError: true);
                          }
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            for (int i = 3; i > 0; i--)
                              Positioned(
                                left: -4.0 * i,
                                child: Container(
                                  height: 40,
                                  width: 110,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2 * i),
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                ),
                              ),
                            Container(
                              height: 40,
                              width: 110,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Center(
                                child: provider.isLoading
                                    ? const LoadingIndicator(size: 20, color: Colors.orange)
                                    : const Text(
                                  'Next »»',
                                  style: TextStyle(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
