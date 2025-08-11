import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';
import '../consts/colors.dart';
import '../provider/drawer_provider.dart'; // Adjust this path as needed

class DrawerWidget extends StatelessWidget {
  final AdvancedDrawerController controller;
  final Widget child;

  const DrawerWidget({
    super.key,
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);

    return AdvancedDrawer(
      backdrop: Container(color: Colors.white),
      controller: controller,
      animationCurve: Curves.easeInOut,
      animationDuration: const Duration(milliseconds: 300),
      animateChildDecoration: true,
      rtlOpening: false,
      disabledGestures: false,
      childDecoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: child,
      drawer: SafeArea(
        child: ListTileTheme(
          textColor: Colors.black,
          iconColor: Colors.black,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: screenHeight * 0.09,
                      width: screenWidth * 0.3,
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/logo.png',
                          fit: BoxFit.cover,
                          height: screenHeight * 0.06,
                          width: screenWidth * 0.2,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Done For\nYour PROS',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.045,
                          ),
                        ),
                        Text(
                          'Zeeshan Ashraf',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: screenWidth * 0.035,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ListTile(
                        onTap: () => drawerProvider.navigateToHome(context),
                        leading: const Icon(Icons.home),
                        title: const Text('Home', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToClientHub(context),
                        leading: const Icon(Icons.contacts_outlined),
                        title: const Text('Client Hub (0)', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToMapPro(context),
                        leading: const Icon(Icons.area_chart),
                        title: const Text('Map measure Pro', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToService(context),
                        leading: const Icon(Icons.cleaning_services_rounded),
                        title: const Text('Service', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToEmailAutomation(context),
                        leading: const Icon(Icons.email_outlined),
                        title: const Text('Email Automation', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToTextAndEmailBlast(context),
                        leading: const Icon(Icons.speaker_group_outlined),
                        title: const Text('Text & Email Blasts', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToInvoices(context),
                        leading: const Icon(Icons.newspaper_rounded),
                        title: const Text('Invoices', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToExpenses(context),
                        leading: const Icon(Icons.money),
                        title: const Text('Expenses', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToTimeTracker(context),
                        leading: const Icon(Icons.watch_later),
                        title: const Text('Time Tracker', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToLeadGeneration(context),
                        leading: const Icon(Icons.leaderboard),
                        title: const Text('Lead Generation', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToSettings(context),
                        leading: const Icon(Icons.headphones),
                        title: const Text('Virtual Call Team (0)', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToSubscription(context),
                        leading: const Icon(Icons.subtitles_sharp),
                        title: const Text('Subscription Package', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToResources(context),
                        leading: const Icon(Icons.note_add_outlined),
                        title: const Text('Resources', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToSupport(context),
                        leading: const Icon(Icons.support_agent),
                        title: const Text('Support', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ListTile(
                        onTap: () => drawerProvider.navigateToTermsCondition(context),
                        leading: const Icon(Icons.punch_clock_outlined),
                        title: const Text('Terms & Services', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      // ← Only the onTap below is changed to show a confirmation dialog
                      ListTile(
                        leading: const Icon(Icons.logout),
                        title: const Text(
                          'Logout',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        onTap: () async {
                          final shouldLogout = await showDialog<bool>(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(color: AppColors.primaryOrange, width: 2),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                title: const Text(
                                  "Confirm Logout",
                                  style: TextStyle(color: Colors.black),
                                ),
                                content: const Text(
                                  "Are you sure you want to logout?",
                                  style: TextStyle(color: Colors.black),
                                ),
                                actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                actions: [
                                  // "No" button
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(false),
                                    child: const Text(
                                      "No",
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),

                                  // Spacing between buttons
                                  const SizedBox(width: 12),

                                  // "Yes" button inside an orange container
                                  GestureDetector(
                                    onTap: () => Navigator.of(context).pop(true),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryOrange,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        "Yes",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );

                          if (shouldLogout == true) {
                            drawerProvider.navigateToLogout(context);
                          }
                        },
                      ),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
