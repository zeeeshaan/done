import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';
import 'package:dotted_border/dotted_border.dart';

import '../../../Widgets/drawer.dart';
import '../../../consts/colors.dart';
import '../../../provider/drawer_provider.dart';

class Resources extends StatelessWidget {
  const Resources({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);
    final media = MediaQuery.of(context).size;

    return DrawerWidget(
      controller: drawerProvider.controller,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColors.primaryOrange,
          title: const Text("Resources", style: TextStyle(color: Colors.white)),
          leading: IconButton(
            color: Colors.white,
            onPressed: () => drawerProvider.toggleDrawer(),
            icon: ValueListenableBuilder<AdvancedDrawerValue>(
              valueListenable: drawerProvider.controller,
              builder: (_, value, __) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Icon(
                    value.visible ? Icons.clear : Icons.menu,
                    key: ValueKey<bool>(value.visible),
                  ),
                );
              },
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 78.0),
          child: Column(
            children: [
              Center(
                child: Container(
                  width: media.width * 0.9,
                  // Adjust height as needed; screenshot shows all items fit inside a tall box
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ResourceButton(label: "Academy", onTap: () {/* TODO: handle tap */}),
                      const SizedBox(height: 12),
                      _ResourceButton(label: "Calculators", onTap: () {/* TODO */}),
                      const SizedBox(height: 12),
                      _ResourceButton(label: "National Averages", onTap: () {/* TODO */}),
                      const SizedBox(height: 12),
                      _ResourceButton(label: "Get Universal Contract", onTap: () {/* TODO */}),
                      const SizedBox(height: 12),
                      _ResourceButton(label: "Marketing Videos", onTap: () {/* TODO */}),
                      const SizedBox(height: 12),
                      _ResourceButton(label: "Get 1000 FREE Postcards", onTap: () {/* TODO */}),
                      const SizedBox(height: 12),
                      _ResourceButton(label: "Get Free Business Insurance Quote", onTap: () {/* TODO */}),
                      const SizedBox(height: 12),
                      // Dashed-border item
                  // Replace the DottedBorder block with this Container:

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.blueAccent,
                        width: 1.5,
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        // TODO: handle tap
                      },
                      child: const Text(
                        "Get A Website Here",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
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
  }
}

/// A helper widget to draw each white “button”
/// inside the orange container.
class _ResourceButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _ResourceButton({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
