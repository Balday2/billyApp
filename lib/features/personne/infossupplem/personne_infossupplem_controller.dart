
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/personne/infossupplem/models/personne_infossupplem_form_model.dart';
import 'package:billy/features/personne/infossupplem/models/personne_infossupplem_model.dart';
import 'package:billy/features/personne/infossupplem/personne_infossupplem_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class PersonneInfosSupplemController extends GetxController {

  static PersonneInfosSupplemController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> infosSupplems = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> infosSupplemAction = ResponseClassify<dynamic>.completed(null).obs;

  final genre = TextEditingController(); 
  final nationalite = TextEditingController(); 
  final dateNaissance = TextEditingController(); 
  final lieuNaissance = TextEditingController(); 
  final situationMatrimoniale = TextEditingController(); 
  final typePieceIdentite = TextEditingController(); 
  GlobalKey<FormState> infosSupplemFormKey = GlobalKey<FormState>();


  void autoFillFields(PersonneInfosSupplemModel model) {
    genre.text = model.genre ?? '';
    nationalite.text = model.nationalite ?? '';
    dateNaissance.text = model.dateNaissance ?? '';
    situationMatrimoniale.text = model.situationMatrimoniale ?? '';
    typePieceIdentite.text = model.typePieceIdentite ?? '';
    lieuNaissance.text = model.lieuNaissance ?? '';
  }

  void eraseFields() {
    genre.clear();
    nationalite.clear();
    dateNaissance.clear();
    lieuNaissance.clear();
    situationMatrimoniale.clear();
    typePieceIdentite.clear();
  }

  PersonneInfosSupplemFormModel newInfosSupplem() {
    return PersonneInfosSupplemFormModel(
      genre: genre.text.trim(),
      nationalite: nationalite.text.trim(),
      dateNaissance: dateNaissance.text.trim(),
      lieuNaissance: lieuNaissance.text.trim(),
      situationMatrimoniale: situationMatrimoniale.text.trim(),
      typePieceIdentite: typePieceIdentite.text.trim(),
    );
  }

  Future<void> getInfosSupplems() async {
    infosSupplems.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneInfosSupplemRepository.get()
      .then((value) {
        if(value != null){
          infosSupplems.value = ResponseClassify<PersonneInfosSupplemModel>
          .completed(PersonneInfosSupplemModel.infosSupplemFromJson(value));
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
      await PersonneInfosSupplemRepository.update(newInfosSupplem())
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