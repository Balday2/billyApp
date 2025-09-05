
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/personne/heritiers/personne_heritier_repository.dart';
import 'package:billy/features/personne/heritiers/models/personne_heritier_form_model.dart';
import 'package:billy/features/personne/heritiers/models/personne_heritier_model.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class PersonneHeritierController extends GetxController {

  static PersonneHeritierController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> heritiers = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> heritierAction = ResponseClassify<dynamic>.completed(null).obs;

  final nom = TextEditingController(); 
  final prenom = TextEditingController(); 
  final telephone = TextEditingController(); 
  final relation = TextEditingController(); 
  final heritierId = TextEditingController(); 
  GlobalKey<FormState> heritierFormKey = GlobalKey<FormState>();


  void autoFillFields(PersonneHeritierModel model) {
    heritierId.text = model.id.toString();
    nom.text = model.nom ?? '';
    prenom.text = model.prenom ?? '';
    relation.text = model.natureRelation ?? '';
    telephone.text = model.telephone ?? '';
  }

  void eraseFields() {
    heritierId.clear();
    nom.clear();
    prenom.clear();
    telephone.clear();
    relation.clear();
  }

  PersonneHeritierFormModel newHeritier() {
    return PersonneHeritierFormModel(
      id: int.tryParse(heritierId.text.trim()),
      nom: nom.text.trim(),
      prenom: prenom.text.trim(),
      telephone: telephone.text.trim(),
      natureRelation: relation.text.trim(),
    );
  }

  Future<void> getHeritiers() async {
    heritiers.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneHeritierRepository.get()
      .then((value) {
        if(value != null){
          heritiers.value = ResponseClassify<List<PersonneHeritierModel>>.completed(PersonneHeritierModel.heritierListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        heritiers.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // add heritier
  Future<void> addHeritier() async {
    heritierAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneHeritierRepository.add(newHeritier())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          heritierAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getHeritiers();
        }
      })
      .onError((AppException error, stackTrace) {
        heritierAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

  // update heritier
  Future<void> updateHeritier() async {
    heritierAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneHeritierRepository.update(newHeritier())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          heritierAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getHeritiers();
        }
      })
      .onError((AppException error, stackTrace) {
        heritierAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // delete heritier 
  Future<void> deleteHeritier(int id) async {
    heritierAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneHeritierRepository.delete(id)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          heritierAction.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getHeritiers();
        }
      })
      .onError((AppException error, stackTrace) {
        heritierAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}