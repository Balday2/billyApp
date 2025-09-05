import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/features/authentication/controllers/register_controller.dart';
import 'package:billy/features/authentication/screens/register/widgets/register_header.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';

class EntrepriseStep1 extends StatefulWidget {
  const EntrepriseStep1({super.key});

  @override
  State<EntrepriseStep1> createState() => _EntrepriseStep1State();
}

class _EntrepriseStep1State extends State<EntrepriseStep1> {

  final nom = TextEditingController(); 
  final formKey = GlobalKey<FormState>();
  final controller = RegisterController.instance;

  void onSubmit(){
    XHelperFunctions.dismissFocusCheckFormKey(context, formKey, () async {
      controller.entrepriseCreateModel.value = controller.entrepriseCreateModel.value.copyWith(
        nom: nom.text
      );
      controller.increaseStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Veillez donner le nom de votre entreprise',
        ),

        const SizedBox(height: XSizes.spaceBtwItems),

        Form(
          key: formKey,
          child: Column(
            children: [
              AutofillGroup(
                child: TextFormField(
                  controller: nom,
                  validator: (value) => XValidation.validateEmptyText('entreprise', value),
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Votre entreprise'
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: XSizes.spaceBtwItems),
        XFullButtonWithLoading(onPressed:onSubmit, title: 'Continuer')
      ],
    );
  }
}


class EntrepriseStep2 extends StatefulWidget {
  const EntrepriseStep2({super.key});

  @override
  State<EntrepriseStep2> createState() => _EntrepriseStep2State();
}

class _EntrepriseStep2State extends State<EntrepriseStep2> {

  final adresse = TextEditingController(); 
  final formKey = GlobalKey<FormState>();
  final controller = RegisterController.instance;

  void onSubmit(){
    XHelperFunctions.dismissFocusCheckFormKey(context, formKey, () async {
      controller.entrepriseCreateModel.value = controller.entrepriseCreateModel.value.copyWith(
        adresse: adresse.text,
      );
      controller.increaseStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Veuillez donner l\'adresse de votre entreprise',
        ),

        const SizedBox(height: XSizes.spaceBtwItems),

        Form(
          key: formKey,
          child: Column(
            children: [
              AutofillGroup(
                child: TextFormField(
                  controller: adresse,
                  autofillHints: const [AutofillHints.addressCity],
                  validator: (value) => XValidation.validateEmptyText('adresse', value, femal: 'e'),
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Adresse'
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: XSizes.spaceBtwItems),
        XFullButtonWithLoading(onPressed:onSubmit, title: 'Continuer')
      ],
    );
  }
}



class EntrepriseStep3 extends StatefulWidget {
  const EntrepriseStep3({super.key});

  @override
  State<EntrepriseStep3> createState() => _EntrepriseStep3State();
}

class _EntrepriseStep3State extends State<EntrepriseStep3> {

  final rccm = TextEditingController(); 
  final nif = TextEditingController(); 
  final formKey = GlobalKey<FormState>();
  final controller = RegisterController.instance;

  void onSubmit(){
    XHelperFunctions.dismissFocusCheckFormKey(context, formKey, () async {
      controller.entrepriseCreateModel.value = controller.entrepriseCreateModel.value.copyWith(
        rccm: rccm.text,
        nif: nif.text,
      );
      controller.increaseStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Renseignez le RCCM et le NIF de votre entreprise',
        ),

        const SizedBox(height: XSizes.spaceBtwItems),

        Form(
          key: formKey,
          child: Column(
            children: [
              AutofillGroup(
                child: TextFormField(
                  controller: rccm,
                  validator: (value) => XValidation.validateEmptyText('RCCM', value),
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'RCCM'
                  ),
                ),
              ),
              const SizedBox(height: XSizes.spaceBtwInputFields/2),
              AutofillGroup(
                child: TextFormField(
                  controller: nif,
                  validator: (value) => XValidation.validateEmptyText('NIF', value),
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'NIF'
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: XSizes.spaceBtwItems),
        XFullButtonWithLoading(onPressed:onSubmit, title: 'Continuer')
      ],
    );
  }
}


class EntrepriseStep4 extends StatefulWidget {
  const EntrepriseStep4({super.key});

  @override
  State<EntrepriseStep4> createState() => _EntrepriseStep4State();
}

class _EntrepriseStep4State extends State<EntrepriseStep4> {

  final email = TextEditingController(); 
  final telephone = TextEditingController(); 
  final formKey = GlobalKey<FormState>();
  final controller = RegisterController.instance;

  void onSubmit(){
    XHelperFunctions.dismissFocusCheckFormKey(context, formKey, () async {
      controller.entrepriseCreateModel.value = controller.entrepriseCreateModel.value.copyWith(
        emailEntreprise: email.text,
        telephoneEntreprise: telephone.text
      );
      controller.increaseStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Renseignez le telephone et l\'email de votre entreprise',
        ),

        const SizedBox(height: XSizes.spaceBtwItems),

        Form(
          key: formKey,
          child: Column(
            children: [
              AutofillGroup(
                child: TextFormField(
                  controller: telephone,
                  autofillHints: const [AutofillHints.telephoneNumber],
                  validator: (value) => XValidation.validatePhoneNumber(value),
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Téléphone'
                  ),
                ),
              ),
              const SizedBox(height: XSizes.spaceBtwInputFields/2),
              AutofillGroup(
                child: TextFormField(
                  controller: email,
                  autofillHints: const [AutofillHints.email],
                  validator: (value) => XValidation.validateEmail(value),
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email'
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: XSizes.spaceBtwItems),
        XFullButtonWithLoading(onPressed:onSubmit, title: 'Continuer')
      ],
    );
  }
}