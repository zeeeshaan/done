import 'package:done/consts/colors.dart';
import 'package:flutter/material.dart';
import '../../Widgets/brand_card.dart';
import '../../Widgets/custom_text_field.dart';
import '../../Widgets/payment_option.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;
    final horizontalPadding = size.width * 0.05;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryOrange,
        title: const Text(
          'Payment Methods',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(
                Icons.notifications, color: Colors.white, size: 30),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: 46.0, horizontal: horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Credit/Debit card section (non-selectable)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.black),
                  color: Colors.white54,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: Colors.blue, width: 4),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "Credit/Debit Card",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        brandCard("assets/visa.png"),
                        brandCard("assets/master.png"),
                        brandCard("assets/amex.png", isBlue: true),
                      ],
                    ),
                    const Divider(color: Colors.black, thickness: 1),
                    paymentOption('paypal', 'assets/paypal.png'),
                    const Divider(color: Colors.black),
                    paymentOption('gpay', 'assets/gpay.png'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Expiration & CVV
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Expiration Date",
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                      Row(
                        children: [
                          Text(
                            "Security Code",
                            style: TextStyle(fontSize: 18, color: Colors.black),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.error_outline_sharp, color: Colors.black,
                              size: 20),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      Expanded(child: CustomTextField(hintText: "MM/YY")),
                      SizedBox(width: 16),
                      Expanded(child: CustomTextField(hintText: "CVV")),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Card number',
                style: TextStyle(fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const CustomTextField(hintText: '0000 0000 0000 0000'),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.lock_outline, color: Colors.black, size: 20),
                  SizedBox(width: 10),
                  Text('Secure payment with SSL Encryption',
                      style: TextStyle(fontSize: 16)),
                  SizedBox(width: 10),
                  Icon(Icons.error_outline_sharp, color: Colors.black, size: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}