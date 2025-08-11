import 'package:flutter/material.dart';

void showToast(BuildContext context, String message, {bool isError = false}) {
  final color = isError ? Colors.red : Colors.green;

  final scaffold = ScaffoldMessenger.of(context);
  scaffold.showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: color,
      duration: const Duration(seconds: 2),
    ),
  );
}
