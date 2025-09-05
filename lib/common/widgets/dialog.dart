import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XDialog {
  
  static Future dialog({required Widget child, bool outSided = true}) {
    return Get.dialog(
      barrierDismissible: false,
      Scaffold(
        backgroundColor: Colors.transparent,
        body: TapRegion(
          onTapInside: (tap) => {},
          onTapOutside: (tap) => {
            if(outSided){
              Get.back()
            }
          },
          child: Center(
            child: child,
          ),
        ),
      )
    );
  }
}