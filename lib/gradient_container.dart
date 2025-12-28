import 'package:first_app/dice_roller.dart';
import 'package:flutter/material.dart';

var startAlignment = AlignmentGeometry.topCenter;
var endAlignment = AlignmentGeometry.bottomCenter;

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key, required this.colors});

  final List<Color> colors;

  // Multiple Constructor functions usage here

  const GradientContainer.pink({super.key})
    : colors = const [Colors.pink, Colors.pink];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: startAlignment,
          end: endAlignment,
          colors: colors,
        ),
      ),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 216, 60, 12),
        body: Center(child: DiceRoller()),
      ),
    );
  }
}
