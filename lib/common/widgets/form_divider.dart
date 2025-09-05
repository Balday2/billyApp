import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/helpers/helper_functions.dart';

/// ----- or signin with ------
class XFormDivider extends StatelessWidget {
  const XFormDivider({super.key, required this.dividerText});
  final String dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = XHelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: Divider(color: dark ? XColors.darkGrey : XColors.grey,  thickness: 0.5, indent: 60, endIndent: 5)),
        Text(dividerText, style: Theme.of(context).textTheme.labelMedium),
        Flexible(child: Divider(color: dark ? XColors.darkGrey : XColors.grey,  thickness: 0.5, indent: 5, endIndent: 60))
      ],
    );
  }
}