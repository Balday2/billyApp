
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/entreprise/infos_detaillee/models/entreprise_infos_detaillee_form_model.dart';
import 'package:billy/features/entreprise/infos_detaillee/models/entreprise_infos_detaillee_model.dart';
import 'package:billy/features/entreprise/infos_detaillee/entreprise_infos_detaillee_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class EntrepriseInfosDetailleeController extends GetxController {

  static EntrepriseInfosDetailleeController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> infosDetaillees = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> infosDetailleAction = ResponseClassify<dynamic>.completed(null).obs;


  final nom = TextEditingController(); 
  final adresse = TextEditingController(); 
  final rccm = TextEditingController(); 
  final reference = TextEditingController(); 
  GlobalKey<FormState> infosDetailleFormKey = GlobalKey<FormState>();


  void autoFillFields(EntrepriseInfosDetailleeModel model) {
    nom.text = model.nom ?? '';
    adresse.text = model.adresse ?? '';
    reference.text = model.reference ?? '';
    rccm.text = model.rccm ?? '';
  }

  void eraseFields() {
    nom.clear();
    adresse.clear();
    rccm.clear();
    reference.clear();
  }

  EntrepriseInfosDetailleeFormModel newInfosDetaille() {
    return EntrepriseInfosDetailleeFormModel(
      nom: nom.text.trim(),
      adresse: adresse.text.trim(),
      rccm: rccm.text.trim(),
      reference: reference.text.trim(),
    );
  }

  Future<void> get() async {
    infosDetaillees.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseInfosDetailleeRepository.get()
      .then((value) {
        if(value != null){
          infosDetaillees.value = ResponseClassify<EntrepriseInfosDetailleeModel>.completed(EntrepriseInfosDetailleeModel.infosDetailleeFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        infosDetaillees.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


    // update infosDetaille
  Future<void> updateInfosDetaille() async {
    infosDetailleAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseInfosDetailleeRepository.update(newInfosDetaille())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          infosDetailleAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          get();
        }
      })
      .onError((AppException error, stackTrace) {
        infosDetailleAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }
}