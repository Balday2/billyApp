import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class XFetchError extends StatelessWidget {
  const XFetchError({super.key, required this.error});
  final String error;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Image.asset(XImages.error, height: 80, width: 80),
                const SizedBox(height: XSizes.spaceBtwItems),
                Align(
                  alignment: Alignment.center,
                  child: Text(error)
                ),
              ],
            ),
          )
        ),
    );
  }
}