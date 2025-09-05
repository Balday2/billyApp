import 'package:billy/features/wallet/wallet_controller.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class XHomeTab extends StatelessWidget {
  const XHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = WalletController.instance;
    return Obx((){
        return Row(
          children: [
            Expanded(
              child: "Portefeuille".text.color(
                controller.tabIndex.value == 0 ? Colors.white : Colors.black
              ).xl2.makeCentered().p(15)
              .box.color(
                controller.tabIndex.value == 0 ? XColors.primary : Colors.transparent
              ).withRounded(value: 30).make()
              .onInkTap(() {
                controller.tabIndex.value = 0;
              })
            ),
            const SizedBox(width: XSizes.spaceBtwItems),
            Expanded(
              child: "Placements".text.color(
                controller.tabIndex.value == 1 ? Colors.white : Colors.black
              ).xl2.makeCentered().p(15)
              .box.color(
                controller.tabIndex.value == 1 ? XColors.primary : Colors.transparent
              ).withRounded(value: 30).make()
              .onInkTap(() {
                controller.tabIndex.value = 1;
              })
            ),
          ],
        ).box.withRounded(value: 30).gray300.make();
      }
    );
  }
}