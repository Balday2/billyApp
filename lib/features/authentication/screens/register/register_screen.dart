import 'package:billy/features/authentication/screens/register/widgets/entreprise_steps.dart';
import 'package:billy/features/authentication/screens/register/widgets/loading_step.dart';
import 'package:billy/features/authentication/screens/register/widgets/personnal_steps.dart';
import 'package:billy/features/authentication/screens/register/widgets/wallet_steps.dart';
import 'package:billy/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/common/styles/spacing_styles.dart';
import 'package:billy/features/authentication/controllers/register_controller.dart';


class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController(), permanent: true);
    return Scaffold(
      body: Obx((){
          return Padding(
              padding: XSpacingStyles.paddingWithAppbarHeight,
              child: IndexedStack(
                index: controller.currentStep.value,
                children:  [
                  // portefeuille steps 
                  const WalletSpte1(),
                  const WalletSpte2(),
                  const WalletSpte3(),
                  const WalletSpte4(),
                  if(controller.walletCreateModel.value.genre == WalletGenreEnum.investisseur.name)...[
                    const WalletSpte5(),
                  ],

                  if(controller.walletCreateModel.value.categorie == WalletCategoryEnum.personne.name)...[
                    // if categorie == 'personne' 
                    const PersonnalStep1(),
                    const PersonnalStep2(),
                    const PersonnalStep3(),
                    PersonnalStep4(),
                    const PersonnalStep5(),
                    const PersonnalStep6(),
                  ] else ...[
                    // if categorie == 'entreprise' 
                    const EntrepriseStep1(),
                    const EntrepriseStep2(),
                    const EntrepriseStep3(),
                    const EntrepriseStep4(),
                  ],



                  // LoadingStep 
                  const XLoadingStep()
                ],
              ),
            );
        }
      ),
    );
  }
}