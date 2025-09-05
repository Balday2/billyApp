import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/utils/constants/colors.dart';

class XBackButton extends StatelessWidget {
  const XBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => Get.back(), 
      icon: Icon(Icons.adaptive.arrow_back, size: 20.0, color: XColors.white)
    );
  }
}