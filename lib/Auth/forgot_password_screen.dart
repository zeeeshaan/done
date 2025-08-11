import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Widgets/custom_text_field.dart';
import '../Widgets/custom_button.dart';
import '../Widgets/loading-indicator.dart';
import '../Widgets/toast_message.dart';
import '../provider/forgot_password_provider.dart'; // Your toast function

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<ForgotPasswordProvider>(
        builder: (context, forgotPasswordProvider, _) {
          return Stack(
            children: [
              // Center-right image
              Positioned(
                top: media.height * 0.26,
                right: 0,
                child: Image.asset('assets/right.png', fit: BoxFit.contain),
              ),
              // Bottom-left image
              Align(
                alignment: Alignment.bottomLeft,
                child: Image.asset('assets/left.png', fit: BoxFit.contain),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Logo
                      Center(
                        child: SizedBox(
                          height: media.height * 0.16,
                          width: media.width * 0.7,
                          child: Image.asset(
                            'assets/logo.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: media.height * 0.13),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: media.width * 0.05),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: const [
                            Text(
                              'Forgot Password',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Enter your email address to reset your password',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: media.height * 0.04),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: media.width * 0.05),
                        child: Column(
                          children: [
                            CustomTextField(
                              hintText: 'Email',
                              prefixIcon: Icons.email_outlined,
                              controller: forgotPasswordProvider.emailController,
                            ),
                            SizedBox(height: media.height * 0.03),

                            // Show loading indicator if loading, else button
                            forgotPasswordProvider.isLoading
                                ? const LoadingIndicator(size: 28, color: Colors.orange)
                                : CustomButton(
                              text: 'Reset Password',
                              onPressed: () async {
                                FocusScope.of(context).unfocus();

                                final result = await forgotPasswordProvider.resetPassword();

                                if (result == null) {
                                  // Success toast
                                  showToast(
                                    context,
                                    "Password reset email sent. Please check your inbox.",
                                    isError: false,
                                  );
                                  Navigator.of(context).pop(); // back to login
                                } else {
                                  // Error toast
                                  showToast(context, result, isError: true);
                                }
                              },
                            ),

                            SizedBox(height: media.height * 0.025),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Remember password? ",
                                  style: TextStyle(fontSize: 16, color: Colors.blue),
                                ),
                                GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: const Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
