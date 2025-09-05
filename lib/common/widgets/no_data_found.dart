import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class XNoDataFound extends StatelessWidget {
  const XNoDataFound({
    super.key, 
    this.error = 'Aucune donnée trouvée'
  });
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
                Image.asset(XImages.noData, height: 80, width: 80),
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