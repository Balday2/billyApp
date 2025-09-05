import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/heritiers/personne_heritier_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonneHeritierForm extends StatelessWidget {
  const PersonneHeritierForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = PersonneHeritierController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit 
          ? const Text('Modifier un heritier')
          : const Text('Ajouter un heritier'),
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
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.heritierFormKey, () async {
                      if(toEdit){
                        controller.updateHeritier();
                      } else {
                        controller.addHeritier();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.heritierAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = PersonneHeritierController.instance;
    return Form(
      key: controller.heritierFormKey,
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