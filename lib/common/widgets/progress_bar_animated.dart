import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class XProgressBarAnimated extends StatelessWidget {
  const XProgressBarAnimated({
    super.key, 
    required this.currentStep, 
    required this.totalSteps
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: LinearProgressIndicator(
        value: (currentStep + 1) / totalSteps,
        color: XColors.secondary,
      ),
    );
  }
}