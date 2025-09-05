
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/documents/models/document_form_model.dart';
import 'package:billy/features/documents/models/document_model.dart';
import 'package:billy/features/documents/document_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class DocumentController extends GetxController {

  static DocumentController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> documents = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> documentAction = ResponseClassify<dynamic>.completed(null).obs;

  final reference = TextEditingController(); 
  final description = TextEditingController(); 
  final lien = TextEditingController(); 
  final documentId = TextEditingController(); 
  var filePicked = false.obs;
  GlobalKey<FormState> documentFormKey = GlobalKey<FormState>();


  void autoFillFields(DocumentModel model) {
    documentId.text = model.id.toString();
    reference.text = model.reference ?? '';
    description.text = model.description ?? '';
    lien.text = model.lien ?? '';
    filePicked.value = model.lien != null;
  }

  void eraseFields() {
    documentId.clear();
    reference.clear();
    description.clear();
    lien.clear();
  }

  DocumentFormModel newDocument() {
    return DocumentFormModel(
      id: int.tryParse(documentId.text.trim()),
      reference: reference.text.trim(),
      description: description.text.trim(),
      lien: lien.text.trim()
    );
  }

  Future<void> getDocuments() async {
    documents.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await DocumentRepository.get()
      .then((value) {
        if(value != null){
          documents.value = ResponseClassify<List<DocumentModel>>.completed(DocumentModel.documentListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        documents.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // add Document
  Future<void> addDocument() async {
    documentAction.value = ResponseClassify<String?>.loading();
    if(lien.text != '') {
      ResponseClassify<dynamic>.completed(
        await DocumentRepository.add(newDocument())
        .then((value) {
          if(value != null){
            final response = jsonDecode(value);
            documentAction.value = ResponseClassify<String>.completed(response['success']);
            eraseFields();
            Get.back();
            XLoaders.successSnackBar(title: 'Information', message: response['success']);
            getDocuments();
          }
        })
        .onError((AppException error, stackTrace) {
          documentAction.value = ResponseClassify<String>.error(error.message);
          XLoaders.errorSnackBar(title: "Erreur", message: error.message);
        })
      );
    } else {
      XLoaders.errorSnackBar(title: "Erreur", message: 'Veuillez selectionner un fichier');
    }
  }


  Future<void> uploadFile(String file) async {
    documentAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await DocumentRepository.uploadFile(file)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          lien.text = response['filename'];
          documentAction.value = ResponseClassify<String>.completed(null);
        }
      })
      .onError((AppException error, stackTrace) {
        documentAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

  // update Document
  Future<void> updateDocument() async {
    documentAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await DocumentRepository.update(newDocument())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          documentAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getDocuments();
        }
      })
      .onError((AppException error, stackTrace) {
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
        documentAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // delete Document 
  Future<void> deleteDocument(int id) async {
    documentAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await DocumentRepository.delete(id)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          documentAction.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getDocuments();
        }
      })
      .onError((AppException error, stackTrace) {
        documentAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}