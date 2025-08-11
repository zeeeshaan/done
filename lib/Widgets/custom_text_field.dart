import 'package:flutter/material.dart';

import '../consts/colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSuffixTap;
  final Color? color;
  final InputDecoration? decoration;
  final int maxLines;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.controller,
    this.onChanged,
    this.onSuffixTap,
    this.color,
    this.decoration,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    final defaultDecoration = InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(fontSize: media.width * 0.036),
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, size: media.width * 0.06)
          : null,
      suffixIcon: suffixIcon != null
          ? GestureDetector(
        onTap: onSuffixTap,
        child: Icon(suffixIcon, size: media.width * 0.06),
      )
          : null,
      contentPadding: EdgeInsets.symmetric(
        vertical: media.height * 0.020,
        horizontal: media.width * 0.04,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: AppColors.primaryOrange, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: color ?? Colors.grey[100],
    );

    return TextField(
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      maxLines: maxLines,
      style: TextStyle(fontSize: media.width * 0.040),
      decoration: decoration ?? defaultDecoration,
    );
  }
}
