import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/payment_method.dart';
import 'brand_card.dart';

/// Payment option with selector
Widget paymentOption(String method, String imageAsset) {
  return Row(
    children: [
      Consumer<PaymentProvider>(
        builder: (context, provider, _) {
          final isSelected = provider.selectedMethod == method;
          return GestureDetector(
            onTap: () => provider.setSelectedMethod(method),
            child: Container(
              width: 20,
              height: 20,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blue, width: 2),
                color: isSelected ? Colors.blue : Colors.white,
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
          );
        },
      ),
      brandCard(imageAsset),
    ],
  );
}
