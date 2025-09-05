import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/infossupplem/entreprise_infossupplem_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EntrepriseInfosSupplemForm extends StatelessWidget {
  const EntrepriseInfosSupplemForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = EntrepriseInfosSupplemController.instance;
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
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.infosSupplemFormKey, () async {
                      if(toEdit){
                        controller.updateInfosSupplem();
                      } else {
                        // controller.addInfosSupplem();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.infosSupplemAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = EntrepriseInfosSupplemController.instance;
    return Form(
      key: controller.infosSupplemFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          children: [
        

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
              controller: controller.taille,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('La taille', value, femal: 'e'),
              decoration: const InputDecoration(
                labelText: 'La taille'
              ),
            ),


            const SizedBox(height: XSizes.spaceBtwInputFields),
            TextFormField(
              controller: controller.bp,
              textInputAction: TextInputAction.done,
              validator: (value) => XValidation.validateEmptyText('Bp', value),
              decoration: const InputDecoration(
                labelText: 'Bp'
              ),
            ),
        
        
          ],
        ),
      ),
    );
  }
}