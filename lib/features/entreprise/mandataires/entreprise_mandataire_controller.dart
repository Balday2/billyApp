
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/entreprise/mandataires/entreprise_mandataire_repository.dart';
import 'package:billy/features/entreprise/mandataires/models/entreprise_mandataire_form_model.dart';
import 'package:billy/features/entreprise/mandataires/models/entreprise_mandataire_model.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class EntrepriseMandataireController extends GetxController {

  static EntrepriseMandataireController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> mandataires = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> mandataireAction = ResponseClassify<dynamic>.completed(null).obs;

  final nom = TextEditingController(); 
  final type = TextEditingController(); 
  final telephone = TextEditingController(); 
  final email = TextEditingController(); 
  final mandataireId = TextEditingController(); 
  GlobalKey<FormState> mandataireFormKey = GlobalKey<FormState>();


  void autoFillFields(EntrepriseMandataireModel model) {
    mandataireId.text = model.id.toString();
    nom.text = model.nom ?? '';
    type.text = model.type ?? '';
    email.text = model.email ?? '';
    telephone.text = model.telephone ?? '';
  }

  void eraseFields() {
    mandataireId.clear();
    nom.clear();
    type.clear();
    telephone.clear();
    email.clear();
  }

  EntrepriseMandataireFormModel newMandataire() {
    return EntrepriseMandataireFormModel(
      id: int.tryParse(mandataireId.text.trim()),
      nom: nom.text.trim(),
      type: type.text.trim(),
      telephone: telephone.text.trim(),
      email: email.text.trim(),
    );
  }

  Future<void> getMandataires() async {
    mandataires.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseMandataireRepository.get()
      .then((value) {
        if(value != null){
          mandataires.value = ResponseClassify<List<EntrepriseMandataireModel>>.completed(EntrepriseMandataireModel.mandataireListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        mandataires.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // add mandataire
  Future<void> addMandataire() async {
    mandataireAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseMandataireRepository.add(newMandataire())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          mandataireAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getMandataires();
        }
      })
      .onError((AppException error, stackTrace) {
        mandataireAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

  // update mandataire
  Future<void> updateMandataire() async {
    mandataireAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseMandataireRepository.update(newMandataire())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          mandataireAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getMandataires();
        }
      })
      .onError((AppException error, stackTrace) {
        mandataireAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // delete mandataire 
  Future<void> deleteMandataire(int id) async {
    mandataireAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseMandataireRepository.delete(id)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          mandataireAction.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getMandataires();
        }
      })
      .onError((AppException error, stackTrace) {
        mandataireAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}