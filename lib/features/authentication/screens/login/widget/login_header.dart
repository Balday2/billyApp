import 'package:flutter/material.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/constants/sizes.dart';


class XLoginHeader extends StatelessWidget {
  const XLoginHeader({super.key, required this.title, required this.subTitle});
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: XSizes.sm),
        const Align(
          alignment: Alignment.topCenter,
          child: Image(
            height: 100,
            image: AssetImage(XImages.appLogo)
          ),
        ),
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: XSizes.sm),
        Align(
          alignment: Alignment.topLeft,
          child: Text(subTitle, style: Theme.of(context).textTheme.bodyMedium)
        ),
      ],
    );
  }
}