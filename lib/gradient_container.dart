import 'package:flutter/material.dart';

import 'package:first_app/styled_text.dart';
import 'package:first_app/dice_roller.dart';

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key, required this.colors});

  GradientContainer.purple({super.key})
    : colors = [
        const Color.fromARGB(255, 44, 2, 117),
        Colors.deepPurple.shade900,
      ];

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      // child: Center(child: StyledText('A whole new world')),
      child: Center(child: DiceRoller()),
    );
  }
}
