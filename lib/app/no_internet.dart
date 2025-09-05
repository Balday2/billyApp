import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoInternet extends StatelessWidget {
  const NoInternet({super.key});

  @override
  Widget build(BuildContext context) {
    // final network = Get.put(NetworkManager());
    // print('no internet, ${network.connectionStatus.value}');
    return Scaffold(
      body: Obx(() => const Center(
          child: Text('no internet'),
        ))
      );
  }
}