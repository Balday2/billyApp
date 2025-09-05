import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class XStepButton extends StatelessWidget {
  const XStepButton({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return label.text.displaySmall(Get.context!)
        .fontWeight(FontWeight.w300).size(30).gray700.makeCentered().p(10)
        .box.width(Get.width).border(width: 3, color: Vx.gray400).rounded.make();
  }
}