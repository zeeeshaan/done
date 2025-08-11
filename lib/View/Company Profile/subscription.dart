import 'package:done/Widgets/custom_button.dart';
import 'package:done/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';

import '../../Widgets/drawer.dart';
import '../../Widgets/subscription _button.dart';
import '../../consts/lists/feature list.dart';
import '../../provider/drawer_provider.dart';
import '../../provider/featurelist_provider.dart';
import '../../provider/subscription_provider.dart';

class Subscription extends StatelessWidget {
  const Subscription({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen size using MediaQuery
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding;
    final drawerProvider = Provider.of<DrawerProvider>(context);

    return Consumer2<SubscriptionProvider, FeatureProvider>(
      builder: (context, subscriptionProvider, featureProvider, _) {
        return DrawerWidget(
          controller: drawerProvider.controller,
          child: Scaffold(
            backgroundColor: AppColors.primaryOrange,
            appBar: AppBar(
              title: const Text('Home Screen',style: TextStyle(color: Colors.white),),
              backgroundColor: AppColors.primaryOrange,
              leading: IconButton(
                color: Colors.white,
                onPressed: () => drawerProvider.toggleDrawer(),
                icon: ValueListenableBuilder<AdvancedDrawerValue>(
                  valueListenable: drawerProvider.controller,
                  builder: (_, value, __) {
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Semantics(
                        label: 'Menu',
                        onTapHint: 'expand drawer',
                        child: Icon(
                          value.visible ? Icons.clear : Icons.menu,
                          key: ValueKey<bool>(value.visible),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: size.width * 0.05, // Responsive horizontal padding
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    height: size.height * 0.18, // Responsive height
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceEvenly, // evenly space items vertically
                      crossAxisAlignment:
                      CrossAxisAlignment.center, // center items horizontally
                      children: const [
                        Text(
                          "Welcome to DONE FOR\nYOUR PROS",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black),
                        ),
                        Text(
                          "UNLOCK ANY TIER FOR\n14 DAYS FREE",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Choose your plan to get started",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: size.height * 0.01), // Responsive spacing
                  Text(
                    'Packages',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Choose package that best fit for your\nneed',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                  SizedBox(height: 10),
// Subscription button
                  Container(
                    height: size.height * 0.06, // Responsive height
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        subscriptionButton("Premium", true, onTap: () {  }),
                        subscriptionButton("Platinum", false, onTap: () {  }),
                        subscriptionButton("Ultimate", false, onTap: () {  }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

// Scrollable content below
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 20,
                              horizontal: 30,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Premium", style: TextStyle(fontSize: 17)),
                                SizedBox(height: 20),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "\$29.99/month",
                                        style: TextStyle(
                                          fontSize: 17,
                                          color: Colors.black,
                                          decoration: TextDecoration.lineThrough,
                                        ),
                                      ),
                                      TextSpan(text: "  "),
                                      TextSpan(
                                        text: "FREE",
                                        style: TextStyle(
                                          fontSize: 17,
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "\$299.99/year",
                                        style: TextStyle(
                                          fontSize: 17,
                                          color: Colors.black,
                                          decoration: TextDecoration.lineThrough,
                                        ),
                                      ),
                                      WidgetSpan(child: SizedBox(width: 8)),
                                      WidgetSpan(
                                        alignment: PlaceholderAlignment.middle,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.green,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Text(
                                            'SAVE 20%',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 20),
                                CustomButton(text: "Subscribe", onPressed: () {}),
                                SizedBox(height: 10),
                                Divider(color: Colors.grey, thickness: 2),
                                SizedBox(height: 10),

// Show Features
                                Consumer<FeatureProvider>(
                                  builder:
                                      (context, provider, _) => Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      if (provider.showFeatures) ...[
                                        SizedBox(height: 10),
                                        Text(
                                          "Features",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        FeatureListWidget(),
                                      ],
                                      SizedBox(height: 10),
                                      GestureDetector(
                                        onTap:
                                            () =>
                                            context
                                                .read<FeatureProvider>()
                                                .toggleFeatures(),
                                        child: Center(
                                          child: Text(
                                            provider.showFeatures
                                                ? "Hide Features"
                                                : "Show Features",
                                            style: TextStyle(
                                              color: Colors.blue,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
// 2nd Container for  ADDS On features
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Adds-ons",
                                  style: TextStyle(
                                    fontSize: 23,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Enhance your subscription with these\npowerful adds_ons",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 370,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Done cam",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$19.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Advance camera tools for on-site\ndocumentation and measurement",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(height: 10),
                                      Center(
                                        child: Container(
                                          height: 150,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            color: Colors.blueAccent,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/mockup.png',
                                              fit: BoxFit.contain,
                                              width: 180,
                                              height: 130,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
// 3rd Container for Client Hub
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 390,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Client Hub",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$29.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Client portal for easier communication\nand document sharing",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/client.png',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
//4th Container
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 410,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Virtual Call Team",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$99.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Ai powered phone calls to handle\nclient inquire and schedule\nappointments automatically",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/meeting.jpg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
//5th Container
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 400,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Dashboard Analytics",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$14.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Detailed business analytics and \nreporting dashboard",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/graph.jpg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
//6th Container
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 400,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Inspection Report",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$12.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Create detailed inspection form for\nyour business",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/report.jpg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
//7thn Container
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 400,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mass text & Email campaigns",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$19.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Send mass emails and texts to\nyour clients",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/client.png',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
// 8th Container
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 400,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Contact Form",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$9.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Custom contact form to capture\nleads directly from your website",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/form.jpg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
// 9th Container
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 400,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Map measuring Tool",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$12.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Enhance your subscription with this\npowerful adds-on",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/measuring.jpg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
// 10th Container
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                                  height: 390,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Text and Email Authentication",
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "\$12.99/month",
                                        style: TextStyle(fontSize: 17),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "Setup authentic email sequences\nbased on client actions",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 180,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              'assets/auth.jpg',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
// Button in second Container
                                      SizedBox(height: 15),
                                      CustomButton(
                                        text: "Add to Plan",
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
      },
    );
  }
}
