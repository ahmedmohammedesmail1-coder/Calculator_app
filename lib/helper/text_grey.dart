import 'package:flutter/material.dart';

// ignore: must_be_immutable
class TextGrey extends StatelessWidget {
  TextGrey({super.key, required this.data});
  String data;
  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: const TextStyle(
        color: Colors.deepPurple,
        fontSize: 15,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}
