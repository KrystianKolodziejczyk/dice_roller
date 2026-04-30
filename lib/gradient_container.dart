import 'package:flutter/material.dart';
import 'package:first_app/dice_roller.dart';

const Alignment startAlignment = Alignment.topLeft;
const Alignment endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  const GradientContainer({
    super.key,
    required this.firstColor,
    required this.secondColor,
  });

  const GradientContainer.purple({super.key})
    : firstColor = Colors.deepPurple,
      secondColor = Colors.indigo;

  final Color firstColor;
  final Color secondColor;

  @override
  Widget build(context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [firstColor, secondColor],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}
