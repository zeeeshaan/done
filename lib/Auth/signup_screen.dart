import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../Widgets/custom_text_field.dart';
import '../Widgets/custom_button.dart';
import '../provider/signup_provider.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Consumer<SignupProvider>(
        builder: (context, signupProvider, _) {
          return Stack(
            children: [
              // Right image
              Positioned(
                top: screenHeight * 0.25,
                right: 0,
                child: Image.asset('assets/right.png', fit: BoxFit.contain),
              ),
              // Bottom-left image
              Align(
                alignment: Alignment.bottomLeft,
                child: Image.asset('assets/left.png', fit: BoxFit.contain),
              ),
              // Main form
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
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
                                'Welcome to Signup',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.075,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.002),
                              Text(
                                'Create your account',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                'Sign up to get started',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.black,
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
                                hintText: 'Username',
                                prefixIcon: Icons.person_outline,
                                controller: usernameController,
                              ),
                              SizedBox(height: screenHeight * 0.018),
                              CustomTextField(
                                hintText: 'Email',
                                prefixIcon: Icons.email_outlined,
                                controller: emailController,
                              ),
                              SizedBox(height: screenHeight * 0.018),
                              CustomTextField(
                                hintText: 'Password',
                                prefixIcon: Icons.lock_outline,
                                obscureText: signupProvider.obscurePassword,
                                controller: passwordController,
                                suffixIcon: signupProvider.obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                onSuffixTap: signupProvider.toggleObscurePassword,
                              ),
                              SizedBox(height: screenHeight * 0.018),
                              CustomTextField(
                                hintText: 'Confirm Password',
                                prefixIcon: Icons.lock_outline,
                                obscureText: signupProvider.obscurePassword,
                                controller: confirmPasswordController,
                                suffixIcon: signupProvider.obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                onSuffixTap: signupProvider.toggleObscurePassword,
                              ),
                              SizedBox(height: screenHeight * 0.025),
                              signupProvider.isLoading
                                  ? const Center(child: CircularProgressIndicator())
                                  : CustomButton(
                                text: 'Sign Up',
                                onPressed: () async {
                                  // Set provider values
                                  signupProvider.setUsername(usernameController.text);
                                  signupProvider.setEmail(emailController.text);
                                  signupProvider.setPassword(passwordController.text);
                                  signupProvider.setConfirmPassword(confirmPasswordController.text);

                                  final result = await signupProvider.signUp();

                                  if (result != null) {
                                    Fluttertoast.showToast(
                                      msg: result,
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      toastLength: Toast.LENGTH_LONG,
                                    );
                                  } else {
                                    Fluttertoast.showToast(
                                      msg: "Signup successful!",
                                      backgroundColor: Colors.green,
                                      textColor: Colors.white,
                                      toastLength: Toast.LENGTH_LONG,
                                    );
                                    // Navigate if needed
                                  }
                                },
                              ),
                             /* SizedBox(height: screenHeight * 0.025),
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(color: Colors.grey[300], thickness: 1),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025),
                                    child: Text(
                                      'Or',
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: screenWidth * 0.035,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(color: Colors.grey[300], thickness: 1),
                                  ),
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.018),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () {},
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
                                    onTap: () {},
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
                                    "Already have an account? ",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: screenWidth * 0.035,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      'Login',
                                      style: TextStyle(
                                        fontSize: screenWidth * 0.04,
                                        color: Colors.orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.1),
                            ],
                          ),
                        ),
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
