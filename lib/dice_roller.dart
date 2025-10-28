import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'dart:math'; // para generar números aleatorios

final randomizer = Random(); // instancia de la clase Random para generar números aleatorios

// StatefulWidget porque el dado cambia de estado al ser presionado
class DiceRoller extends StatefulWidget{
  const DiceRoller({super.key});

  @override
  State<StatefulWidget> createState() {
    return _DiceRollerState();
  }
  
}

class _DiceRollerState extends State<DiceRoller>{ // clase privada

  var activeDiceImage = 'assets/imagenes/dice-2.png';
  var currentDiceRoll = 2;

  void rollDice(){
    //código para cambiar la imagen del dado
    currentDiceRoll = randomizer.nextInt(6)+1; // genera un número aleatorio entre 1 y 6
    setState(() {
      activeDiceImage = 'assets/imagenes/dice-$currentDiceRoll.png';
    });
    
  }
  @override
  Widget build(context){
    return Column(
      mainAxisSize: MainAxisSize.min, // para que el column ocupe el mínimo espacio posible
      children: [
        Image.asset(
          activeDiceImage,
          width: 250,
          height: 250,
        ),
        TextButton(
          onPressed: rollDice, // función que se ejecuta al presionar el botón
          style: TextButton.styleFrom(
            padding: EdgeInsets.only(top:5), 
            foregroundColor: Colors.white,
            textStyle: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: const Text('Tirar dado'),
        ),
      ],
    );
  }
}