import 'package:billy/common/widgets/progress_bar_animated.dart';
import 'package:billy/features/authentication/controllers/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/common/widgets/custom_shapes/containers/widget_rounded.dart';
import 'package:billy/utils/constants/sizes.dart';


class XRegisterHeader extends StatelessWidget {
  const XRegisterHeader({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return Align(
      alignment: Alignment.topLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XWidgetRounded(
            widget: const Icon(Icons.arrow_back, size: 18.0),
            onPressed: () {
              if(controller.currentStep.value > 0){
                controller.currentStep.value--;
              } else {
                Get.back();
              }
            }
          ),
          const SizedBox(height: XSizes.sm),
          Obx(() {
              return XProgressBarAnimated(
                currentStep: controller.currentStep.value, 
                totalSteps: controller.registerStepsLength.value
              );
            }
          ),
          const SizedBox(height: XSizes.spaceBtwSections),
          Text(title, style: Theme.of(context).textTheme.displaySmall!.apply(fontSizeFactor: 0.8)),
        ],
      ),
    );
  }
}

