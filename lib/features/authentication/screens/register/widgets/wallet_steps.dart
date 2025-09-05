import 'package:billy/features/authentication/controllers/register_controller.dart';
import 'package:billy/features/authentication/screens/register/widgets/register_header.dart';
import 'package:billy/features/authentication/screens/register/widgets/step_button.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

Widget stepButton(String label, Function(String value) onTap) {
    final controller = RegisterController.instance;

  return XStepButton(label: label)
    .onTap((){
      onTap(label);
      controller.increaseStep();
    }
  );
}

class WalletSpte1 extends StatelessWidget {
  const WalletSpte1({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return Column(
        children: [
          const XRegisterHeader(
            title: 'Quel type de portefeuille souhaitez-vous utiliser?',
          ),
          const SizedBox(height: XSizes.spaceBtwSections),
          stepButton(
            'Court-terme', 
            (value) => {
              controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(type: value.toLowerCase())
            }
          ),
           const SizedBox(height: XSizes.spaceBtwSections/2),
           stepButton(
            'Long-terme', 
            (value) => {
              controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(type: value.toLowerCase())
            }
          ),
        ],
    );
  }
}


class WalletSpte2 extends StatelessWidget {
  const WalletSpte2({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Choisissez un type de signature?',
        ),
        const SizedBox(height: XSizes.spaceBtwSections),
        stepButton(
          'Seul', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(signature: value.toLowerCase())
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Conjoint', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(signature: value.toLowerCase())
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Séparée', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(signature: value.toLowerCase())
          }
        ),
      ],
    );
  }
}


class WalletSpte3 extends StatelessWidget {
  const WalletSpte3({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return  Column(
      children: [
        const XRegisterHeader(
          title: 'Qelle nature de portefeuille souhaitez-vous utiliser?',
        ),
        const SizedBox(height: XSizes.spaceBtwSections),
        stepButton(
          'Petite', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(nature: value.toLowerCase())
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Moyenne', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(nature: value.toLowerCase())
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Grande', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(nature: value.toLowerCase())
          }
        ),
      ],
    );
  }
}


class WalletSpte4 extends StatelessWidget {
  const WalletSpte4({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return  Column(
      children: [
        const XRegisterHeader(
          title: 'Quel genre de portefeuille souhaitez-vous utiliser?',
        ),
        const SizedBox(height: XSizes.spaceBtwSections),
        stepButton(
          'Investisseur', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(genre: value.toLowerCase()),
          }
        ),
         const SizedBox(height: XSizes.spaceBtwSections/2),
         stepButton(
          'Entreprise', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(
              genre: value.toLowerCase(),
              categorie: 'entreprise'
            ),
            controller.registerStepsLength.value = 8
          }
        ),
      ],
    );
  }
}


class WalletSpte5 extends StatelessWidget {
  const WalletSpte5({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return  Column(
      children: [
        const XRegisterHeader(
          title: 'Choisissez une catégorie de portefeuille?',
        ),
        const SizedBox(height: XSizes.spaceBtwSections),
        stepButton(
          'Entreprise', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(categorie: value.toLowerCase()),
            controller.registerStepsLength.value = 9
          }
        ),
         const SizedBox(height: XSizes.spaceBtwSections/2),
         stepButton(
          'Personne', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(categorie: value.toLowerCase()),
            controller.registerStepsLength.value = 11
          }
        ),
      ],
    );
  }
}
