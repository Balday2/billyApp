import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/helpers/helper_functions.dart';

class XForgotPasswordText extends StatelessWidget {
  const XForgotPasswordText({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = XHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        Wrap(
          children: [
            Text("Avez-vous oublié", style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(width: XSizes.spaceBtwItems/4),
            InkWell(
              onTap: () {},
              child: Text(
                "Le Mot de passe?", style: Theme.of(context).textTheme.bodyMedium!.apply(
                  color: dark ? XColors.white : XColors.primary,
                ),
              ),
            )
          ],
        )
      ],
    );
  }
}