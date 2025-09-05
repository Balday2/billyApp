
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/entreprise/affiliees/entreprise_affiliees_repository.dart';
import 'package:billy/features/entreprise/affiliees/models/entreprise_affiliees_form_model.dart';
import 'package:billy/features/entreprise/affiliees/models/entreprise_affiliees_model.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class EntrepriseAffilieesController extends GetxController {

  static EntrepriseAffilieesController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> affiliees = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> affilieesAction = ResponseClassify<dynamic>.completed(null).obs;

  final nom = TextEditingController(); 
  final adresse = TextEditingController(); 
  final telephone = TextEditingController(); 
  final email = TextEditingController(); 
  final affilieesId = TextEditingController(); 
  GlobalKey<FormState> affilieesFormKey = GlobalKey<FormState>();


  void autoFillFields(EntrepriseAffilieesModel model) {
    affilieesId.text = model.id.toString();
    nom.text = model.nom ?? '';
    adresse.text = model.adresse ?? '';
    email.text = model.email ?? '';
    telephone.text = model.telephone ?? '';
  }

  void eraseFields() {
    affilieesId.clear();
    nom.clear();
    adresse.clear();
    telephone.clear();
    email.clear();
  }

  EntrepriseAffilieesFormModel newAffiliees() {
    return EntrepriseAffilieesFormModel(
      id: int.tryParse(affilieesId.text.trim()),
      nom: nom.text.trim(),
      adresse: adresse.text.trim(),
      telephone: telephone.text.trim(),
      email: email.text.trim(),
    );
  }

  Future<void> getAffilieess() async {
    affiliees.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseAffilieesRepository.get()
      .then((value) {
        if(value != null){
          affiliees.value = ResponseClassify<List<EntrepriseAffilieesModel>>.completed(EntrepriseAffilieesModel.affilieesListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        affiliees.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // add affiliees
  Future<void> addAffiliees() async {
    affilieesAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseAffilieesRepository.add(newAffiliees())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          affilieesAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getAffilieess();
        }
      })
      .onError((AppException error, stackTrace) {
        affilieesAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

  // update affiliees
  Future<void> updateAffiliees() async {
    affilieesAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseAffilieesRepository.update(newAffiliees())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          affilieesAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getAffilieess();
        }
      })
      .onError((AppException error, stackTrace) {
        affilieesAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // delete affiliees 
  Future<void> deleteAffiliees(int id) async {
    affilieesAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseAffilieesRepository.delete(id)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          affilieesAction.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getAffilieess();
        }
      })
      .onError((AppException error, stackTrace) {
        affilieesAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}