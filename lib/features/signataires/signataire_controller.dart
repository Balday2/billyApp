
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/signataires/models/signataire_form_model.dart';
import 'package:billy/features/signataires/models/signataire_model.dart';
import 'package:billy/features/signataires/signataire_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class SignataireController extends GetxController {

  static SignataireController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> signataires = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> signataireAction = ResponseClassify<dynamic>.completed(null).obs;

  final email = TextEditingController(); 
  final nom = TextEditingController(); 
  final telephone = TextEditingController(); 
  final description = TextEditingController(); 
  final photo = TextEditingController(); 
  final type = TextEditingController(); 
  final signataireId = TextEditingController(); 
  var filePicked = false.obs;

  GlobalKey<FormState> signataireFormKey = GlobalKey<FormState>();


  void autoFillFields(SignataireModel model) {
    signataireId.text = model.id.toString();
    email.text = model.email ?? '';
    nom.text = model.nom ?? '';
    telephone.text = model.telephone ?? '';
    type.text = model.type ?? '';
    photo.text = model.photo ?? '';
    filePicked.value = model.photo != null;

  }

  void eraseFields() {
    signataireId.clear();
    email.clear();
    nom.clear();
    telephone.clear();
    type.clear();
    description.clear();
    photo.clear();
  }

  SignataireFormModel newSignataire() {
    return SignataireFormModel(
      id: int.tryParse(signataireId.text.trim()),
      email: email.text.trim(),
      nom: nom.text.trim(),
      telephone: telephone.text.trim(),
      type: type.text.trim(),
      description: description.text.trim(),
      photo: photo.text.trim()
    );
  }

  Future<void> getSignataires() async {
    signataires.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await SignataireRepository.get()
      .then((value) {
        if(value != null){
          signataires.value = ResponseClassify<List<SignataireModel>>.completed(SignataireModel.signataireListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        signataires.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // add signataire
  Future<void> addSignataire() async {
    signataireAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await SignataireRepository.add(newSignataire())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          signataireAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getSignataires();
        }
      })
      .onError((AppException error, stackTrace) {
        signataireAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

  // update signataire
  Future<void> updateSignataire() async {
    signataireAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await SignataireRepository.update(newSignataire())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          signataireAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getSignataires();
        }
      })
      .onError((AppException error, stackTrace) {
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
        signataireAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // delete signataire 
  Future<void> deleteSignataire(int id) async {
    signataireAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await SignataireRepository.delete(id)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          signataireAction.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getSignataires();
        }
      })
      .onError((AppException error, stackTrace) {
        signataireAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}