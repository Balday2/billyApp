import 'package:billy/features/authentication/screens/register/register_screen.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/common/styles/spacing_styles.dart';
import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/authentication/controllers/login_controller.dart';
import 'package:billy/features/authentication/screens/login/login_form.dart';
import 'package:billy/features/authentication/screens/login/widget/login_header.dart';
import 'package:billy/utils/constants/sizes.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: XSpacingStyles.paddingWithAppbarHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const XLoginHeader(
                title: 'Connectez-vous\nà votre Compte',
                subTitle: '',
              ),
              const SizedBox(height: XSizes.spaceBtwSections),
              const XLoginForm(),
              const SizedBox(height: XSizes.spaceBtwSections),
              Obx(() => XFullButtonWithLoading(
                    onPressed: () {
                      XHelperFunctions.dismissFocusCheckFormKey(context, controller.loginFormKey, () async {
                        controller.loginWithFileNumber();
                      });
                    },
                    title: 'Continuer',
                    loading: controller.loginStatus.value.status == ResponseEnum.loading
                  )
              ),
              const SizedBox(height: XSizes.spaceBtwSections/2),
              XFullButtonWithLoading(
                onPressed: () => Get.to(() => const RegisterScreen()),
                title: 'S\'enroler',
                style: buttonStyleTertiary
              ),
              // const SizedBox(height: XSizes.spaceBtwSections),

              // const XForgotPasswordText(),
            ],
          ),
        ),
      )
    );
  }
}