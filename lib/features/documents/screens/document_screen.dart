import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/documents/models/document_model.dart';
import 'package:billy/features/documents/screens/document_form.dart';
import 'package:billy/features/documents/document_controller.dart';
import 'package:billy/features/documents/widgets/document_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DocumentScreen extends StatelessWidget {
  const DocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DocumentController());
    controller.getDocuments();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations du document'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() {
            if(controller.documents.value.status == ResponseEnum.loading) {
              return const XCircularProgress(color: XColors.black);
            }
            else if(controller.documents.value.error != null) {
              return XFetchError(error: controller.documents.value.error!);
            }
            List<DocumentModel> documents = controller.documents.value.data as List<DocumentModel>;
            if(documents.isEmpty) {
              return const XNoDataFound();
            }
            
            return Column(
              children: documents.map((document) => XDocumentItem(documentModel: document)).toList(),
            );
          })
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          controller.filePicked.value = false;
          Get.to(() => const DocumentForm());
        }
      )
    );
  }
}
