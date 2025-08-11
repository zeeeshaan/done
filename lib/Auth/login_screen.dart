import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:done/Auth/signup_screen.dart';
import 'package:done/View/Verification%20Screens/about_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Widgets/custom_text_field.dart';
import '../Widgets/custom_button.dart';
import '../Widgets/loading-indicator.dart';
import '../Widgets/toast_message.dart';
import '../provider/login_provider.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Consumer<LoginProvider>(
        builder: (context, loginProvider, _) {
          return Stack(
            children: [
              Positioned(
                top: screenHeight * 0.22,
                right: 0,
                child: Image.asset('assets/right.png', fit: BoxFit.contain),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Image.asset('assets/left.png', fit: BoxFit.contain),
              ),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Center(
                          child: SizedBox(
                            height: screenHeight * 0.16,
                            width: screenWidth * 0.7,
                            child: Image.asset('assets/logo.png', fit: BoxFit.cover),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome Back',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.075,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.002),
                              Text(
                                'Welcome back,',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                'Login to continue with existing account',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                          child: Column(
                            children: [
                              CustomTextField(
                                hintText: 'Email',
                                prefixIcon: Icons.email_outlined,
                                controller: loginProvider.emailController,
                              ),
                              SizedBox(height: screenHeight * 0.018),
                              CustomTextField(
                                hintText: 'Password',
                                prefixIcon: Icons.lock_outline,
                                suffixIcon: loginProvider.obscurePassword ? Icons.visibility_off : Icons.visibility,
                                obscureText: loginProvider.obscurePassword,
                                controller: loginProvider.passwordController,
                                onSuffixTap: loginProvider.toggleObscurePassword,
                              ),
                              SizedBox(height: screenHeight * 0.012),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: loginProvider.rememberMe,
                                        onChanged: (value) =>
                                            loginProvider.setRememberMe(value ?? false),
                                      ),
                                      Text(
                                        'Remember me',
                                        style: TextStyle(fontSize: screenWidth * 0.035),
                                      ),
                                    ],
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                            const ForgotPasswordScreen()),
                                      );
                                    },
                                    child: Text(
                                      'Forgot Password?',
                                      style: TextStyle(
                                        fontSize: screenWidth * 0.035,
                                        color: Colors.blue,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.025),
                              CustomButton(
                                text: 'Login',
                                onPressed: () async {
                                  FocusScope.of(context).unfocus();

                                  // Show loading dialog
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) => const LoadingIndicator(),
                                  );

                                  // Call provider's login method
                                  final loginResult = await loginProvider.login();

                                  Navigator.of(context).pop(); // remove loading dialog

                                  if (loginResult == null) {
                                    // Login success
                                    showToast(context, "Login successful!", isError: false);
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const AboutScreen()),
                                    );
                                  } else {
                                    // Login failed - show error message
                                    showToast(context, loginResult, isError: true);
                                  }
                                },
                              ),
                              SizedBox(height: screenHeight * 0.025),
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(color: Colors.grey[300], thickness: 1),
                                  ),
                                  Padding(
                                    padding:
                                    EdgeInsets.symmetric(horizontal: screenWidth * 0.025),
                                    child: Text(
                                      'Or',
                                      style:
                                      TextStyle(color: Colors.grey, fontSize: screenWidth * 0.035),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(color: Colors.grey[300], thickness: 1),
                                  ),
                                ],
                              ),
                             /* SizedBox(height: screenHeight * 0.018),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // TODO: Implement Google Sign-in
                                    },
                                    child: Container(
                                      width: screenWidth * 0.11,
                                      height: screenWidth * 0.11,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        borderRadius: BorderRadius.circular(8),
                                        image: const DecorationImage(
                                          image: AssetImage('assets/google.png'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: screenWidth * 0.04),
                                  GestureDetector(
                                    onTap: () {
                                      // TODO: Implement Apple Sign-in
                                    },
                                    child: Container(
                                      width: screenWidth * 0.11,
                                      height: screenWidth * 0.11,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        borderRadius: BorderRadius.circular(8),
                                        image: const DecorationImage(
                                          image: AssetImage('assets/apple.png'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),*/
                              SizedBox(height: screenHeight * 0.018),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Don't have an account? ",
                                    style: TextStyle(color: Colors.grey, fontSize: screenWidth * 0.035),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => SignupScreen()),
                                      );
                                    },
                                    child: Text(
                                      'Sign Up',
                                      style: TextStyle(
                                        fontSize: screenWidth * 0.04,
                                        color: Colors.orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.025),
                            ],
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.1),
                      ],
                    ),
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
