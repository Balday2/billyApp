import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/contacts/personne_contact_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonneContactForm extends StatelessWidget {
  const PersonneContactForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = PersonneContactController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit 
          ? const Text('Modifier un contact')
          : const Text('Ajouter un contact'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              form(),
              const SizedBox(height: XSizes.spaceBtwSections),
              Obx(() => XFullButtonWithLoading(
                  onPressed: () {
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.contactFormKey, () async {
                      if(toEdit){
                        controller.updateContact();
                      } else {
                        controller.addContact();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.contactAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = PersonneContactController.instance;
    return Form(
      key: controller.contactFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          children: [
        
            TextFormField(
              controller: controller.nom,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('nom', value, femal: 'e'),
              decoration: const InputDecoration(
                labelText: 'nom'
              ),
            ),
        
            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.adresse,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('adresse', value),
              decoration: const InputDecoration(
                labelText: 'adresse'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.telephone,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.phone,
              validator: (value) => XValidation.validatePhoneNumber(value),
              decoration: const InputDecoration(
                labelText: 'Téléphone'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
            TextFormField(
              controller: controller.email,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.emailAddress,
              validator: (value) => XValidation.validateEmail(value),
              decoration: const InputDecoration(
                labelText: 'Email'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
            TextFormField(
              controller: controller.relation,
              textInputAction: TextInputAction.done,
              validator: (value) => XValidation.validateEmptyText('Rélation', value),
              decoration: const InputDecoration(
                labelText: 'Rélation'
              ),
            ),
        
        
          ],
        ),
      ),
    );
  }
}