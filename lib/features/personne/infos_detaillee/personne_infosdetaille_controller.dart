
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/personne/infos_detaillee/models/personne_infosdetaille_form_model.dart';
import 'package:billy/features/personne/infos_detaillee/models/personne_infosdetaille_model.dart';
import 'package:billy/features/personne/infos_detaillee/personne_infosdetaille_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class PersonneInfosDetailleController extends GetxController {

  static PersonneInfosDetailleController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> infosDetailles = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> infosDetailleAction = ResponseClassify<dynamic>.completed(null).obs;

  final nom = TextEditingController(); 
  final prenom = TextEditingController(); 
  final telephone = TextEditingController(); 
  final reference = TextEditingController(); 
  final email = TextEditingController(); 
  GlobalKey<FormState> infosDetailleFormKey = GlobalKey<FormState>();


  void autoFillFields(PersonneInfosDetailleModel model) {
    nom.text = model.nom ?? '';
    prenom.text = model.prenom ?? '';
    reference.text = model.reference ?? '';
    email.text = model.email ?? '';
    telephone.text = model.telephone ?? '';
  }

  void eraseFields() {
    nom.clear();
    prenom.clear();
    telephone.clear();
    reference.clear();
    email.clear();
  }

  PersonneInfosDetailleFormModel newInfosDetaille() {
    return PersonneInfosDetailleFormModel(
      nom: nom.text.trim(),
      prenom: prenom.text.trim(),
      telephone: telephone.text.trim(),
      reference: reference.text.trim(),
      email: email.text.trim(),
    );
  }

  Future<void> getInfosDetailles() async {
    infosDetailles.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneInfosDetailleRepository.get()
      .then((value) {
        if(value != null){
          infosDetailles.value = ResponseClassify<PersonneInfosDetailleModel>
          .completed(PersonneInfosDetailleModel.infosDetailleFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        infosDetailles.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

  // update infosDetaille
  Future<void> updateInfosDetaille() async {
    infosDetailleAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneInfosDetailleRepository.update(newInfosDetaille())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          infosDetailleAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getInfosDetailles();
        }
      })
      .onError((AppException error, stackTrace) {
        infosDetailleAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }


}