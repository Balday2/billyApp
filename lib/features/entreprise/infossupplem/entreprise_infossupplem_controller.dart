
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/entreprise/infossupplem/models/entreprise_infossupplem_form_model.dart';
import 'package:billy/features/entreprise/infossupplem/models/entreprise_infossupplem_model.dart';
import 'package:billy/features/entreprise/infossupplem/entreprise_infossupplem_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class EntrepriseInfosSupplemController extends GetxController {

  static EntrepriseInfosSupplemController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> infosSupplems = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> infosSupplemAction = ResponseClassify<dynamic>.completed(null).obs;

  final telephone = TextEditingController(); 
  final email = TextEditingController(); 
  final taille = TextEditingController(); 
  final bp = TextEditingController(); 
  GlobalKey<FormState> infosSupplemFormKey = GlobalKey<FormState>();


  void autoFillFields(EntrepriseInfosSupplemModel model) {
    telephone.text = model.telephone ?? "";
    email.text = model.email ?? "";
    bp.text = model.bp ?? "";
    taille.text = model.taille ?? "";
  }

  void eraseFields() {
    telephone.clear();
    email.clear();
    taille.clear();
    bp.clear();
  }

  EntrepriseInfosSupplemFormModel newInfosSupplem() {
    return EntrepriseInfosSupplemFormModel(
      telephone: telephone.text.trim(),
      email: email.text.trim(),
      taille: taille.text.trim(),
      bp: bp.text.trim(),
    );
  }

  Future<void> getInfosSupplems() async {
    infosSupplems.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseInfosSupplemRepository.get()
      .then((value) {
        if(value != null){
          infosSupplems.value = ResponseClassify<EntrepriseInfosSupplemModel>
          .completed(EntrepriseInfosSupplemModel.infosSupplemFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        infosSupplems.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

  // update infosSupplem
  Future<void> updateInfosSupplem() async {
    infosSupplemAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseInfosSupplemRepository.update(newInfosSupplem())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          infosSupplemAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getInfosSupplems();
        }
      })
      .onError((AppException error, stackTrace) {
        infosSupplemAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }


}