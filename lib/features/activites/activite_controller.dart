
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/activites/activite_repository.dart';
import 'package:billy/features/activites/models/activite_form_model.dart';
import 'package:billy/features/activites/models/activite_model.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class ActiviteController extends GetxController {

  static ActiviteController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> activites = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> activiteAction = ResponseClassify<dynamic>.completed(null).obs;

  final reference = TextEditingController(); 
  final type = TextEditingController(); 
  final description = TextEditingController(); 
  final activiteId = TextEditingController(); 
  GlobalKey<FormState> activiteFormKey = GlobalKey<FormState>();


  void autoFillFields(ActiviteModel model) {
    activiteId.text = model.id.toString();
    reference.text = model.reference ?? "";
    type.text = model.type ?? "";
    description.text = model.description ?? "";
  }

  void eraseFields() {
    activiteId.clear();
    reference.clear();
    type.clear();
    description.clear();
  }

  ActiviteFormModel newActivite() {
    return ActiviteFormModel(
      id: int.tryParse(activiteId.text.trim()),
      reference: reference.text.trim(),
      type: type.text.trim(),
      description: description.text.trim()
    );
  }

  Future<void> getActivites() async {
    activites.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await ActiviteRepository.get()
      .then((value) {
        if(value != null){
          activites.value = ResponseClassify<List<ActiviteModel>>.completed(ActiviteModel.activiteListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        activites.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // add activite
  Future<void> addActivite() async {
    activiteAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await ActiviteRepository.add(newActivite())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          activiteAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getActivites();
        }
      })
      .onError((AppException error, stackTrace) {
        activiteAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

  // update activite
  Future<void> updateActivite() async {
    activiteAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await ActiviteRepository.update(newActivite())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          activiteAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getActivites();
        }
      })
      .onError((AppException error, stackTrace) {
        activiteAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // delete activite 
  Future<void> deleteActivite(int id) async {
    activiteAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await ActiviteRepository.delete(id)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          activiteAction.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getActivites();
        }
      })
      .onError((AppException error, stackTrace) {
        activiteAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}