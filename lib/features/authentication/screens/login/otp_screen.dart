import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/common/styles/spacing_styles.dart';
import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/authentication/controllers/login_controller.dart';
import 'package:pinput/pinput.dart';
import 'package:billy/features/authentication/screens/login/widget/login_header.dart';
import 'package:billy/utils/constants/sizes.dart';


class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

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
                title: 'Verification du code OTP',
                subTitle: 'Entrez le code de verification de 5 chiffres\nqui vous a été envoyé par SMS',
              ),
              const SizedBox(height: XSizes.spaceBtwSections),

              Pinput(
                length: 5,
                onCompleted: (pin) => controller.password.value = pin,
                defaultPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    border: Border.all(color: XColors.primary),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: XSizes.spaceBtwSections),
              Column(
                children: [
                  Text('Si vous n\'avez pas recu le code?,', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
                  InkWell(
                    onTap: () {
                      if(controller.loginStatus.value.status != ResponseEnum.loading) {
                        controller.loginWithFileNumber(true);
                      }
                    },
                    child:Text('Renvoyer un code', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall!.apply(color: XColors.primary))
                  )
                ],
              ),

              const SizedBox(height: XSizes.spaceBtwSections),

              Obx(() => XFullButtonWithLoading(
                    onPressed: () {
                      if(controller.password.value.length == 5) {
                        controller.verifyOtp();
                      }
                    },
                    title: 'Verifier',
                    loading: controller.loginStatus.value.status == ResponseEnum.loading
                  )
              ),
              // const SizedBox(height: XSizes.spaceBtwSections/2),

              // const XForgotPasswordText(),
            ],
          ),
        ),
      )
    );
  }
}