import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Auth/login_screen.dart';
import '../../Widgets/custom_container_list.dart';
import '../../consts/colors.dart';
import '../../provider/drawer_provider.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryOrange,
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          color: Colors.white,
          onPressed: () => context.read<DrawerProvider>().toggleDrawer(),
          icon: const Icon(Icons.menu),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            color: Colors.white,
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 28.0, horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "COMPANY INFO",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(8.0),
                children: const [
                  CustomListItem(icon: Icons.person, title: 'Company Profile'),
                  CustomListItem(icon: Icons.credit_card, title: 'Done For You Payment'),
                  CustomListItem(icon: Icons.attach_money, title: 'Services'),
                  CustomListItem(icon: Icons.category, title: 'Service Categories'),
                  CustomListItem(icon: Icons.money, title: 'Packages'),
                  CustomListItem(icon: Icons.calculate, title: 'Hourly Rate Calculator'),
                  CustomListItem(icon: Icons.lock, title: 'Import Contacts'),
                  CustomListItem(icon: Icons.edit, title: 'Review Multiplier'),
                  CustomListItem(icon: Icons.edit, title: 'Edit Lead Sources'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
