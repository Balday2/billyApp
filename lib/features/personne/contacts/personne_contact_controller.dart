
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/personne/contacts/personne_contact_repository.dart';
import 'package:billy/features/personne/contacts/models/personne_contact_form_model.dart';
import 'package:billy/features/personne/contacts/models/personne_contact_model.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class PersonneContactController extends GetxController {

  static PersonneContactController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> contacts = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> contactAction = ResponseClassify<dynamic>.completed(null).obs;

  final nom = TextEditingController(); 
  final adresse = TextEditingController(); 
  final telephone = TextEditingController(); 
  final relation = TextEditingController(); 
  final email = TextEditingController(); 
  final contactId = TextEditingController(); 
  GlobalKey<FormState> contactFormKey = GlobalKey<FormState>();


  void autoFillFields(PersonneContactModel model) {
    contactId.text = model.id.toString();
    nom.text = model.nom ?? '';
    adresse.text = model.adresse ?? '';
    relation.text = model.relation ?? '';
    email.text = model.email ?? '';
    telephone.text = model.telephone ?? '';
  }

  void eraseFields() {
    contactId.clear();
    nom.clear();
    adresse.clear();
    telephone.clear();
    relation.clear();
    email.clear();
  }

  PersonneContactFormModel newContact() {
    return PersonneContactFormModel(
      id: int.tryParse(contactId.text.trim()),
      nom: nom.text.trim(),
      adresse: adresse.text.trim(),
      telephone: telephone.text.trim(),
      relation: relation.text.trim(),
      email: email.text.trim(),
    );
  }

  Future<void> getContacts() async {
    contacts.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneContactRepository.get()
      .then((value) {
        if(value != null){
          contacts.value = ResponseClassify<List<PersonneContactModel>>.completed(PersonneContactModel.contactListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        contacts.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // add contact
  Future<void> addContact() async {
    contactAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneContactRepository.add(newContact())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          contactAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getContacts();
        }
      })
      .onError((AppException error, stackTrace) {
        contactAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

  // update contact
  Future<void> updateContact() async {
    contactAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneContactRepository.update(newContact())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          contactAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getContacts();
        }
      })
      .onError((AppException error, stackTrace) {
        contactAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  // delete contact 
  Future<void> deleteContact(int id) async {
    contactAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PersonneContactRepository.delete(id)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          contactAction.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getContacts();
        }
      })
      .onError((AppException error, stackTrace) {
        contactAction.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}