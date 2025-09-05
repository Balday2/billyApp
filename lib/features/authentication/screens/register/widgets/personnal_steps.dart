import 'package:billy/common/widgets/date_input_format.dart';
import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/features/authentication/controllers/register_controller.dart';
import 'package:billy/features/authentication/screens/register/widgets/register_header.dart';
import 'package:billy/features/authentication/screens/register/widgets/step_button.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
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

class PersonnalStep1 extends StatefulWidget {
  const PersonnalStep1({super.key});

  @override
  State<PersonnalStep1> createState() => _PersonnalStep1State();
}

class _PersonnalStep1State extends State<PersonnalStep1> {

  final nom = TextEditingController(); 
  final prenom = TextEditingController(); 
  final formKey = GlobalKey<FormState>();
  final controller = RegisterController.instance;

  void onSubmit(){
    XHelperFunctions.dismissFocusCheckFormKey(context, formKey, () async {
      controller.personnalCreateModel.value = controller.personnalCreateModel.value.copyWith(
        nom: nom.text,
        prenom: prenom.text
      );
      controller.increaseStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Renseignez le nom et prenom',
        ),

        const SizedBox(height: XSizes.spaceBtwItems),

        Form(
          key: formKey,
          child: Column(
            children: [
              AutofillGroup(
                child: TextFormField(
                  controller: prenom,
                  autofillHints: const [AutofillHints.name],
                  validator: (value) => XValidation.validateEmptyText('prenom', value),
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Votre prenom'
                  ),
                ),
              ),
              const SizedBox(height: XSizes.spaceBtwInputFields/2),
              AutofillGroup(
                child: TextFormField(
                  controller: nom,
                  autofillHints: const [AutofillHints.familyName],
                  validator: (value) => XValidation.validateEmptyText('nom', value),
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Votre nom'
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


class PersonnalStep2 extends StatefulWidget {
  const PersonnalStep2({super.key});

  @override
  State<PersonnalStep2> createState() => _PersonnalStep2State();
}

class _PersonnalStep2State extends State<PersonnalStep2> {

  final email = TextEditingController(); 
  final telephone = TextEditingController(); 
  final formKey = GlobalKey<FormState>();
  final controller = RegisterController.instance;

  void onSubmit(){
    XHelperFunctions.dismissFocusCheckFormKey(context, formKey, () async {
      controller.personnalCreateModel.value = controller.personnalCreateModel.value.copyWith(
        emailPersonne: email.text,
        telephonePersonne: telephone.text
      );
      controller.increaseStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Renseignez le telephone et l\'email',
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
                    labelText: 'Votre telephone'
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
                    labelText: 'Votre email'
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



class PersonnalStep3 extends StatefulWidget {
  const PersonnalStep3({super.key});

  @override
  State<PersonnalStep3> createState() => _PersonnalStep3State();
}

class _PersonnalStep3State extends State<PersonnalStep3> {

  final dateNaissance = TextEditingController(); 
  final lieuNaissance = TextEditingController(); 
  final nationalite = TextEditingController(); 
  final formKey = GlobalKey<FormState>();
  final controller = RegisterController.instance;

  void onSubmit(){
    XHelperFunctions.dismissFocusCheckFormKey(context, formKey, () async {
      controller.personnalCreateModel.value = controller.personnalCreateModel.value.copyWith(
        dateNaissance: XHelperFunctions.reformatDate(dateNaissance.text),
        lieuNaissance: lieuNaissance.text,
        nationalite: nationalite.text,
      );
      controller.increaseStep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XRegisterHeader(
          title: 'Renseignez la date et lieu de naissance et la nationalité',
        ),

        const SizedBox(height: XSizes.spaceBtwItems),

        Form(
          key: formKey,
          child: Column(
            children: [
              AutofillGroup(
                child: TextFormField(
                  controller: lieuNaissance,
                  autofillHints: const [AutofillHints.addressCityAndState],
                  validator: (value) => XValidation.validateEmptyText('lieu de naissance', value),
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Lieu de naissance'
                  ),
                ),
              ),
              const SizedBox(height: XSizes.spaceBtwInputFields/2),
              XDateInputFormat(dateController: dateNaissance, label: 'Date de naissance'),
              const SizedBox(height: XSizes.spaceBtwInputFields/2),
              AutofillGroup(
                child: TextFormField(
                  controller: nationalite,
                  autofillHints: const [AutofillHints.addressState],
                  validator: (value) => XValidation.validateEmptyText('Nationalité', value, femal: 'e'),
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Nationalité'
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


class PersonnalStep4 extends StatelessWidget {
  PersonnalStep4({super.key});

  final controller = RegisterController.instance;

  void onSubmit(String value){
    controller.personnalCreateModel.value = controller.personnalCreateModel.value.copyWith(sexe: value);
    controller.increaseStep();
  }

  @override
  Widget build(BuildContext context) {
    return  Column(
        children: [
          const XRegisterHeader(
            title: 'Quel est votre genre?',
          ),
          const SizedBox(height: XSizes.spaceBtwSections),
          const XStepButton(label: 'Masculin').onTap(() {
            onSubmit('Masculin');
          }),
          const SizedBox(height: XSizes.spaceBtwSections/2),
          const XStepButton(label: 'Feminin').onTap(() {
            onSubmit('Feminin');
          })
        ],
    );
  }
}


class PersonnalStep5 extends StatelessWidget {
  const PersonnalStep5({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return  Column(
      children: [
        const XRegisterHeader(
          title: 'Quel est votre situation matrimoniale?',
        ),
        const SizedBox(height: XSizes.spaceBtwSections),
        stepButton(
          'Veuf(ve)', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(situation: value)
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Célibataire', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(situation: value)
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Marié(e)', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(situation: value)
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Divorcé(e)', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(situation: value)
          }
        ),
      ],
    );
  }
}

class PersonnalStep6 extends StatelessWidget {
  const PersonnalStep6 ({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RegisterController.instance;
    return  Column(
      children: [
        const XRegisterHeader(
          title: 'Choisissez un type de piéce?',
        ),
        const SizedBox(height: XSizes.spaceBtwSections),
        stepButton(
          'Passport', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(typePiece: value)
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'CIN', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(typePiece: value)
          }
        ),
        const SizedBox(height: XSizes.spaceBtwSections/2),
        stepButton(
          'Autres', 
          (value) => {
            controller.walletCreateModel.value = controller.walletCreateModel.value.copyWith(typePiece: value)
          }
        ),
      ],
    );
  }
}