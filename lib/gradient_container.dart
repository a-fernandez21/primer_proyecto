import 'package:flutter/material.dart';
import 'package:primer_proyecto/dice_roller.dart';

const inicioDegradado = Alignment.topLeft; // const para que no cambie
const finDegradado = Alignment.bottomRight;

class GradientContainer extends StatelessWidget{
  const GradientContainer(this.color1,this.color2,{super.key}); // constructor
  
  final Color color1;
  final Color color2;

  @override
  Widget build(BuildContext context) {
    return Container(
          decoration:  BoxDecoration(
            gradient: LinearGradient(
              colors:  [ // degradado lineal y los [] indican que es una lista
                color1,
                color2,
              ],
              begin: inicioDegradado, // inicio del degradado
              end: finDegradado, // fin del degradado
            )
          ),
          child:  Center(
            child: DiceRoller(), 
            ), // importante poner el hijo que es el widget de text
        );
  }

}