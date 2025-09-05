
import 'package:billy/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/bindings/general_binding.dart';
import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/utils/theme/theme.dart';
import 'package:billy/l10n/translations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: LocaleTranslation(),
      locale: Get.deviceLocale,
      fallbackLocale: const Locale('fr', 'FR'),
      transitionDuration: 700.milliseconds,
      initialBinding: GeneralBinding(),
      theme: XAppTheme.lightTheme,
      home: Scaffold(
        body: Center(
          child: Image.asset(
            XImages.appIcon, 
            height: MediaQuery.sizeOf(context).width/2,
            width: MediaQuery.sizeOf(context).width/2,
          )
        )
      )
    );
  }
}