import 'package:done/View/Home/setting.dart';
import 'package:done/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Widgets/drawer.dart';
import '../../Widgets/nav_bar.dart';
import '../../provider/bottombar_provider.dart';
import '../../provider/drawer_provider.dart';
import 'Notification.dart';
import 'add_screen.dart';
import 'contacts_screen.dart';

// Simple widget for the Home tab content with its own Scaffold
class HomeTabContent extends StatelessWidget {
  const HomeTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryOrange,
        title: const Text(
          "Home Screen",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          color: Colors.white,
          icon: const Icon(Icons.menu),
          onPressed: () => drawerProvider.toggleDrawer(),
        ),
      ),
      body: const Center(
        child: Text(
          'Welcome to the Home Tab!',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// Navigation controller
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Widget> pages = const [
    HomeTabContent(),        // index 0: Home tab content
    ContactsScreen(),         // index 1
    AddScreen(),           //index 2
    NotificationScreen(), //index 3
    Setting(),           // index 4
  ];

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context);
    final bottomNavProvider = Provider.of<BottomNavProvider>(context);

    return DrawerWidget(
      controller: drawerProvider.controller,
      child: Stack(
        children: [
          pages[bottomNavProvider.currentIndex], // Display selected page
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomNavbar(
              currentIndex: bottomNavProvider.currentIndex,
              onPageChanged: (index) {
                if (index >= 0 && index < pages.length) {
                  bottomNavProvider.updateIndex(index); // Update index on tab change
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}