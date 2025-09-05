import 'package:flutter/material.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:get/get.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.image, required this.title, required this.subTitle});

  final String image, title, subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            width: XHelperFunctions.screenWidth() * 0.8,
            // fit: BoxFit.contain,
            // height: Get.width,
            image: AssetImage(image),
          ),
          // const SizedBox(height: XSizes.spaceBtwItems),
          // Text(
          //   title,
          //   style: Theme.of(context).textTheme.headlineMedium,
          //   textAlign: TextAlign.center,
          // ),
          // const SizedBox(height: XSizes.spaceBtwItems),
          // Text(
          //   subTitle,
          //   style: Theme.of(context).textTheme.bodyMedium,
          //   textAlign: TextAlign.center,
          // ),
        ],
    );
  }
}