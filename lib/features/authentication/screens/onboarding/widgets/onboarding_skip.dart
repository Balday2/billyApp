import 'package:flutter/material.dart';
import 'package:billy/features/authentication/controllers/onboarding_controller.dart';

class OnboardingSkip extends StatelessWidget {
  const OnboardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: () => OnBoardingController.instance.skipPage(),
        child: const Text("Sauter"),
    );
  }
}