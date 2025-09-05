import 'package:billy/common/widgets/dropdown.dart';
import 'package:billy/common/widgets/dropdown_input.dart';
import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/common/widgets/image_picker.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/signataires/signataire_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_platform_widgets/flutter_platform_widgets.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class SignataireForm extends StatelessWidget {
  const SignataireForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = SignataireController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit 
          ? const Text('Modifier un signataire')
          : const Text('Ajouter un signataire'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [

              Obx((){
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        controller.filePicked.value ? 'Photo ajoutée' : 'Ajouter une photo',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis
                      ),
                      const SizedBox(width: 5),
                      Icon(controller.filePicked.value ? Icons.check : null, size: 15.0,),
                    ],
                  ).p(10).box.gray300.make().p(10)
                  .onInkTap(() {
                    PickerImageWidget().getImage(
                        onGallery: () async {
                          Get.back();
                          String? file = await PickerImageWidget().pickImageFrom(true, true);
                          if(file != null){
                            controller.filePicked.value = true;
                            controller.photo.text = file;
                          }
                        },
                        onCamera: () async {
                          Get.back();
                          String? file = await PickerImageWidget().pickImageFrom(false, true);
                          if(file != null){
                            controller.filePicked.value = true;
                            controller.photo.text = file;
                          }
                        },
                      );
                  });
                }
              ),
              const SizedBox(height: XSizes.spaceBtwSections/2),
              form(),
              const SizedBox(height: XSizes.spaceBtwSections),
              Obx(() => XFullButtonWithLoading(
                  onPressed: () {
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.signataireFormKey, () async {
                      if(toEdit){
                        controller.updateSignataire();
                      } else {
                        controller.addSignataire();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.signataireAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = SignataireController.instance;
    return Form(
      key: controller.signataireFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          children: [
             

            TextFormField(
              controller: controller.nom,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Nom du signataire', value),
              decoration: const InputDecoration(
                labelText: 'Nom du signataire'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.telephone,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.phone,
              validator: (value) => XValidation.validatePhoneNumber(value),
              decoration: const InputDecoration(
                labelText: 'Téléphone du signataire'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
        
            TextFormField(
              controller: controller.email,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.emailAddress,
              validator: (value) => XValidation.validateEmail(value, femal: 'e'),
              decoration: const InputDecoration(
                labelText: 'Adresse email'
              ),
            ),
        
            const SizedBox(height: XSizes.spaceBtwInputFields),

            XDropDown(
              onClick: (v) { controller.type.text = v; },
              defaultValue: controller.type.text,
              label: 'Type de signataire',
              valuesMap: const {
                'Signataire principal': 'Signataire principal', 
                'Co-signataire': 'Co-signataire'
              },
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.description,
              textInputAction: TextInputAction.done,
              // validator: (value) => XValidation.validateEmptyText('Description', value, femal: 'e'),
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