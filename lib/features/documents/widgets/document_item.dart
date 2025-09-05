import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/edit_delete_popup.dart';
import 'package:billy/common/widgets/images/rounded_image.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/documents/models/document_model.dart';
import 'package:billy/features/documents/screens/document_form.dart';
import 'package:billy/features/documents/document_controller.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XDocumentItem extends StatelessWidget {
  const XDocumentItem({super.key, required this.documentModel});
  final DocumentModel documentModel;

  @override
  Widget build(BuildContext context) {
    final controller = DocumentController.instance;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const XRoundedImage(
                        imageUrl: '', //XConstants.uri+Document.photo!,
                        fit: BoxFit.cover,
                        size: XSizes.avatarSm,
                        isNetworkImage: true,
                      ),
                      const SizedBox(width: XSizes.spaceBtwItems/2),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(documentModel.reference ?? ''),
                          Text(documentModel.description ?? ''),
                        ]
                      ),
                    ],
                  ),
        
                  Obx(() {
                    if(controller.documentAction.value.status == ResponseEnum.loading) {
                      return const XCircularProgress(color: XColors.primary, padding: 0.0);
                    } else {
                    return XEditDeletePopup(
                      edit: () {
                        controller.autoFillFields(documentModel);
                        Get.to(() => const DocumentForm(toEdit: true));
                      },
                      delete: () {
                        controller.deleteDocument(documentModel.id!);
                      },
                    );
                  }})
                ],
              )
            ),
      ),
    );
  }
}