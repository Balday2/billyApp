import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/autresInfos/entreprise_autres_infos_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EntrepriseAutresInfosForm extends StatelessWidget {
  const EntrepriseAutresInfosForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = EntrepriseAutresInfosController.instance;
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
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.autresInfosFormKey, () async {
                      if(toEdit){
                        controller.updateAutresInfos();
                      } else {
                        // controller.addAutresInfos();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.autresInfosAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = EntrepriseAutresInfosController.instance;
    return Form(
      key: controller.autresInfosFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          children: [
        

            TextFormField(
              controller: controller.pays,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Pays', value),
              decoration: const InputDecoration(
                labelText: 'Pays'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.geranExpose,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Geran expose', value),
              decoration: const InputDecoration(
                labelText: 'Geran expose'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
            TextFormField(
              controller: controller.souceActivite,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Souce activite', value, femal: 'e'),
              decoration: const InputDecoration(
                labelText: 'Souce activite'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
            TextFormField(
              controller: controller.revenuAnnuelMoyen,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Revenu annuel moyen', value),
              decoration: const InputDecoration(
                labelText: 'Revenu annuel moyen'
              ),
            ),


            const SizedBox(height: XSizes.spaceBtwInputFields),
            TextFormField(
              controller: controller.autreSource,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Autre source'
              ),
            ),
        
        
          ],
        ),
      ),
    );
  }
}