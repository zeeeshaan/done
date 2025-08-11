import 'package:flutter/material.dart';

class FeatureListWidget extends StatelessWidget {
  const FeatureListWidget({super.key});

  final List<String> features = const [
    "Create & Send Estimates & Invoices",
    "Collect Payments",
    "MapMeasure Pro",
    "Map Street View",
    "Business Analytics Dashboard",
    "Expense Tracking",
    "Mass Import Contacts",
    "Mix Calculator",
    "National Average Guide",
    "Business Calculators",
    "The Review Multiplier",
    "Website Version",
    "1 User",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: features
          .map((feature) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.red, size: 18),
            SizedBox(width: 8),
            Expanded(child: Text(feature, style: TextStyle(fontSize: 14))),
          ],
        ),
      ))
          .toList(),
    );
  }
}
