import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/infos_detaillee/personne_infosdetaille_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonneInfosDetailleForm extends StatelessWidget {
  const PersonneInfosDetailleForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = PersonneInfosDetailleController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit 
          ? const Text('Modifier les informations')
          : const Text('Modifier les informations'),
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
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.infosDetailleFormKey, () async {
                      if(toEdit){
                        controller.updateInfosDetaille();
                      } else {
                        // controller.addInfosDetaille();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.infosDetailleAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = PersonneInfosDetailleController.instance;
    return Form(
      key: controller.infosDetailleFormKey,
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
              controller: controller.prenom,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('prenom', value),
              decoration: const InputDecoration(
                labelText: 'prenom'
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
              controller: controller.reference,
              textInputAction: TextInputAction.done,
              validator: (value) => XValidation.validateEmptyText('Réference', value),
              decoration: const InputDecoration(
                labelText: 'Réference'
              ),
            ),
        
        
          ],
        ),
      ),
    );
  }
}