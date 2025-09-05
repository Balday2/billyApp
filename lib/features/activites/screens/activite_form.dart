import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/activites/activite_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiviteForm extends StatelessWidget {
  const ActiviteForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = ActiviteController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit 
          ? const Text('Modifier une activité')
          : const Text('Ajouter une activité'),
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
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.activiteFormKey, () async {
                      if(toEdit){
                        controller.updateActivite();
                      } else {
                        controller.addActivite();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.activiteAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = ActiviteController.instance;
    return Form(
      key: controller.activiteFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          children: [
        
            TextFormField(
              controller: controller.reference,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Réference', value, femal: 'e'),
              decoration: const InputDecoration(
                labelText: 'Réference'
              ),
            ),
        
            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.type,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Type d\'activite', value),
              decoration: const InputDecoration(
                labelText: 'Type d\'activite'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.description,
              textInputAction: TextInputAction.done,
              validator: (value) => XValidation.validateEmptyText('Description', value, femal: 'e'),
              decoration: const InputDecoration(
                labelText: 'Description'
              ),
              maxLines: 3,
              keyboardType: TextInputType.multiline,
            ),
        
        
          ],
        ),
      ),
    );
  }
}