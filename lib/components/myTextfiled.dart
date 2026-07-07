import 'package:flutter/material.dart';

class Mytextfiled extends StatelessWidget {
  final TextEditingController controller;
  final String lebel;
  Mytextfiled({required this.controller, required this.lebel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        controller: controller,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: lebel,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
        ),
      ),
    );
  }
}
