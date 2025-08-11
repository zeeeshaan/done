import 'package:done/View/Company%20Profile/company_profile.dart';
import 'package:done/Widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Widgets/toast_message.dart';
import '../../consts/colors.dart';
import '../../provider/about_business_provider.dart';


class AboutBusiness extends StatelessWidget {
  const AboutBusiness({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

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
                      child: Image.asset('assets/logo.png', fit: BoxFit.cover),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "Tell us about business",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                  child: Text(
                    "We will use your business info to personalize your experience",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Consumer<BusinessInfoProvider>(
                          builder: (_, provider, __) => CustomTextField(
                            hintText: 'First Name',
                            prefixIcon: Icons.business,
                            onChanged: provider.updateFirstName,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Consumer<BusinessInfoProvider>(
                          builder: (_, provider, __) => CustomTextField(
                            hintText: 'Last Name',
                            prefixIcon: Icons.business_outlined,
                            onChanged: provider.updateLastName,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Consumer<BusinessInfoProvider>(
                    builder: (_, provider, __) => CustomTextField(
                      hintText: 'Phone number',
                      prefixIcon: Icons.phone,
                      onChanged: provider.updatePhone,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// Bottom bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Consumer<BusinessInfoProvider>(
              builder: (_, provider, __) => Container(
                height: 150,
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
                    Stack(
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
                            child: InkWell(
                              onTap: provider.isLoading
                                  ? null
                                  : () async {
                                FocusScope.of(context).unfocus();
                                final result = await provider.saveBusinessInfoToFirebase();

                                if (result == null) {
                                  showToast(context, 'Business info saved successfully', isError: false);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const CompanyProfile()),
                                  );
                                } else {
                                  showToast(context, result, isError: true);
                                }
                              },
                              child: Text(
                                provider.isLoading ? 'Saving...' : 'Next »»',
                                style: const TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
