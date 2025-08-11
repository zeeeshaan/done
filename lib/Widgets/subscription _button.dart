import 'package:flutter/material.dart';

import '../consts/colors.dart';

Widget subscriptionButton(
  String text,
  bool isSelected, {
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 35,
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: isSelected ? AppColors.primaryOrange : Colors.white,
        border: Border.all(color: Colors.black),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    ),
  );
}
