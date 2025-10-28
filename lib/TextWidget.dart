import 'package:flutter/material.dart';


class Textwidget extends StatelessWidget{
  const Textwidget(this.text,{super.key});//: salidaText = text; // constructor

  final String text;

 @override
  Widget build(BuildContext context) {
    return  Text(text,
      style: const TextStyle(
        fontSize: 28,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}