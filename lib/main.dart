
import 'package:flutter/material.dart';
import 'package:primer_proyecto/gradient_container.dart';

// función principal de la aplicación
// ponemos const para que el widget sea constante y no se reconstruya innecesariamente
void main() {
  runApp(
     const MaterialApp(
      home: Scaffold(
        body:GradientContainer(Colors.blue, Colors.purple)
        ),
      ),
  );
}


