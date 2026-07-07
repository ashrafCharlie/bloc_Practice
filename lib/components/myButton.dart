import 'package:flutter/material.dart';

class Mybutton extends StatelessWidget {
  final String buttonText;
  final void Function()? ontap;
  Mybutton({required this.buttonText, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(15.0),
      child: GestureDetector(
        onTap: ontap,
        child: Container(
          height: 50,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Center(child: Text(buttonText,style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold,
          ),)),
        ),
      ),
    );
  }
}
