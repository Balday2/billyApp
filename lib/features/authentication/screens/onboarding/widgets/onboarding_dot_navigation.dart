import 'package:flutter/material.dart';
import 'package:billy/features/authentication/controllers/onboarding_controller.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingDotNavigation extends StatelessWidget {
  const OnboardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance; 

    return SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick ,
        count: 3,
        effect:  const ScaleEffect(
          activeDotColor: XColors.primary,
          dotColor: XColors.black,
          dotHeight: 10,
          dotWidth: 10,
          activePaintStyle: PaintingStyle.stroke,
          activeStrokeWidth: 1.0
        ),
    );
  }
}