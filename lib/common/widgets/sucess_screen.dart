import 'package:flutter/material.dart';
import 'package:billy/common/styles/spacing_styles.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/constants/text_strings.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.image, required this.title, required this.subTitle, required this.onPressed});
  
  final String image, title, subTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
        padding: XSpacingStyles.paddingWithAppbarHeight * 2, 
        child: Column(
          children: [
            Image(image: AssetImage(image), width: XHelperFunctions.screenWidth() * 0.6), 
            const SizedBox(height: XSizes.spaceBtwSections),
            Text(title, style: Theme. of(context).textTheme.headlineMedium, textAlign: TextAlign.center), 
            const SizedBox(height: XSizes.spaceBtwItems),
            Text(subTitle, style: Theme. of(context).textTheme.labelMedium, textAlign: TextAlign.center), 
            const SizedBox(height: XSizes.spaceBtwItems),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onPressed,
                child: const Text(XTexts. tContinue)
              ),
            ),
          ],
        )
      )
    )
  );}
}