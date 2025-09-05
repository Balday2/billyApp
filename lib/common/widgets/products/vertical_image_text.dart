import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/constants/sizes.dart';

class TVerticalImageText extends StatelessWidget {
  const TVerticalImageText({
    super.key, 
    required this.image, 
    required this.title, 
    this.textColor = XColors.white,
    this.backgroundColor, 
    this.onTap
  });

  final String image,title;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: XSizes.spaceBtwItems),
        child: Column(
          children: [
            Container ( 
              width: 56, 
              height: 56, 
              padding: const EdgeInsets.all(XSizes.sm), 
              decoration: BoxDecoration(
                color: backgroundColor ?? (XHelperFunctions.isDarkMode(context) ? XColors.dark : XColors.white),
                borderRadius: BorderRadius. circular (100),
              ),
              child: Image(
                image: AssetImage(image), 
                fit: BoxFit.cover, 
                // color: XColors.dark
              ),
            ),
      
            const SizedBox(height: XSizes.spaceBtwItems / 2),
            SizedBox(
              width: 55,
              child: Text(
                title,
                style: Theme.of(context). textTheme.labelMedium!.apply(color: textColor), maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
            )
      
          ],
        ),
      ),
    );
  }
}