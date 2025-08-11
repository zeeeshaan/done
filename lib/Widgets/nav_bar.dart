// custom_navbar.dart
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';

import '../consts/colors.dart';
class CustomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onPageChanged;

  const CustomNavbar({
    required this.currentIndex,
    required this.onPageChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConvexAppBar(
      style: TabStyle.flip,
      backgroundColor: AppColors.primaryOrange,
      items: const [
        TabItem(
          icon: Icons.home,
          title: 'Home',
        ),
        TabItem(
          icon: Icons.contacts,
          title: 'Contacts',
        ),
        TabItem(
          icon: Icons.add_box,
          title: 'Add',
        ),
        TabItem(
          icon: Icons.message,
          title: 'Message', // New tab
        ),
        TabItem(
          icon: Icons.settings,
          title: 'Setting',
        ),
      ],
      initialActiveIndex: currentIndex,
      onTap: onPageChanged,  // Handle bottom nav tap
    );
  }
}
