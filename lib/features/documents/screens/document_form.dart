import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/common/widgets/image_picker.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/documents/document_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class DocumentForm extends StatelessWidget {
  const DocumentForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = DocumentController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit
          ? const Text('Modifier un document')
          : const Text('Ajouter un document'),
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
                        controller.filePicked.value ? 'Fichier ajouté' : 'Ajouter un fichier',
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
                          controller.uploadFile(file);
                        }
                      },
                      onCamera: () async {
                        Get.back();
                        String? file = await PickerImageWidget().pickImageFrom(false, true);
                        if(file != null){
                          controller.filePicked.value = true;
                          controller.uploadFile(file);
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
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.documentFormKey, () async {
                      if(toEdit){
                        controller.updateDocument();
                      } else {
                        controller.addDocument();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.documentAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = DocumentController.instance;
    return Form(
      key: controller.documentFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          children: [
             

            TextFormField(
              controller: controller.reference,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('Nom de la reference', value),
              decoration: const InputDecoration(
                labelText: 'Nom de la reference'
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