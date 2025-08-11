import 'dart:ui';

import 'package:flutter/material.dart';

/// Card brand image container
Widget brandCard(String asset, {bool isBlue = false}) {
  return Container(
    height: 30,
    width: 110,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5),
      color: isBlue ? Colors.blueAccent.shade400 : Colors.transparent,
      border: Border.all(color: Colors.grey),
    ),
    child: Image.asset(asset, fit: BoxFit.contain),
  );
}

