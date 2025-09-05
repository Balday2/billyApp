import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/infos_detaillee/entreprise_infos_detaillee_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EntrepriseInfosDetailleForm extends StatelessWidget {
  const EntrepriseInfosDetailleForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = EntrepriseInfosDetailleeController.instance;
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
    final controller = EntrepriseInfosDetailleeController.instance;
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
              controller: controller.adresse,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('adresse', value),
              decoration: const InputDecoration(
                labelText: 'adresse'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.rccm,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Rccm', value),
              decoration: const InputDecoration(
                labelText: 'Rccm'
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