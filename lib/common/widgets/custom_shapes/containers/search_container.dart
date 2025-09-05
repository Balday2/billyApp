import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/device/device_utils.dart';

class XSearchContainer extends StatelessWidget {
  const XSearchContainer({
    super.key, 
    required this.text, 
    this.icon, 
    this.showBackground = true,
    this.showBorder = true
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;

  @override
  Widget build(BuildContext context) {
    final dark = XHelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets. symmetric(horizontal: XSizes.defaultSpace),
      child: Container(
        width: XDeviceUtils.getScreenWidth(context),
        padding: const EdgeInsets.all(XSizes.md), 
        decoration: BoxDecoration(
          color:  showBackground ? dark ? XColors.dark : XColors.light : Colors.transparent,
          borderRadius: BorderRadius.circular(XSizes.cardRadiusLg),
          border: showBorder ? Border.all(color: Colors.grey) : null
        ),
        child: Row(
          children: [
            const Icon(Iconsax.search_normal, color: XColors.darkerGrey), 
            const SizedBox(width: XSizes.spaceBtwItems),
            Text( 'Search in Store', style: Theme.of(context). textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}