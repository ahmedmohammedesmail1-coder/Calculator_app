import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  final VoidCallback onTap;
  final TextEditingController controller;
  final String? suffixText;

  const CustomTextField({
    super.key,
    required this.onTap,
    required this.controller,
    this.suffixText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,10}')),
      ],
      onTap: onTap,
      readOnly: true,
      showCursor: true,
      cursorHeight: 40,
      cursorWidth: 1.5,
      cursorColor: Colors.teal,
      controller: controller,
      decoration: InputDecoration(
        suffixText: suffixText,
        suffixStyle: const TextStyle(
            fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),
        hintText: '0.00',
        hintStyle: TextStyle(color: Colors.grey.withOpacity(0.4)),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.all(0),
      ),
      style: const TextStyle(
          color: Colors.teal,
          fontSize: 50,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic),
    );
  }
}
