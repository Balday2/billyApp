import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/affiliees/entreprise_affiliees_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EntrepriseAffilieesForm extends StatelessWidget {
  const EntrepriseAffilieesForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = EntrepriseAffilieesController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit 
          ? const Text('Modifier une affiliation')
          : const Text('Ajouter une affiliation'),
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
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.affilieesFormKey, () async {
                      if(toEdit){
                        controller.updateAffiliees();
                      } else {
                        controller.addAffiliees();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.affilieesAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = EntrepriseAffilieesController.instance;
    return Form(
      key: controller.affilieesFormKey,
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

          ],
        ),
      ),
    );
  }
}