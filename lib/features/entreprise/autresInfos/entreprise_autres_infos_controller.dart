
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/entreprise/autresInfos/models/entreprise_autres_infos_form_model.dart';
import 'package:billy/features/entreprise/autresInfos/models/entreprise_autres_infos_model.dart';
import 'package:billy/features/entreprise/autresInfos/entreprise_autres_infos_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class EntrepriseAutresInfosController extends GetxController {

  static EntrepriseAutresInfosController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> autresInfos = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> autresInfosAction = ResponseClassify<dynamic>.completed(null).obs;

  final pays = TextEditingController(); 
  final geranExpose = TextEditingController(); 
  final souceActivite = TextEditingController(); 
  final revenuAnnuelMoyen = TextEditingController(); 
  final autreSource = TextEditingController(); 
  GlobalKey<FormState> autresInfosFormKey = GlobalKey<FormState>();


  void autoFillFields(EntrepriseAutresInfosModel model) {
    pays.text = model.pays ?? "";
    geranExpose.text = model.geranExpose!.toString();
    souceActivite.text = model.souceActivite ?? "";
    autreSource.text = model.autreSource ?? "";
    revenuAnnuelMoyen.text = model.revenuAnnuelMoyen ?? "";
  }

  void eraseFields() {
    pays.clear();
    geranExpose.clear();
    souceActivite.clear();
    revenuAnnuelMoyen.clear();
    autreSource.clear();
  }

  EntrepriseAutresInfosFormModel newAutresInfos() {
    return EntrepriseAutresInfosFormModel(
      pays: pays.text.trim(),
      geranExpose: int.tryParse(geranExpose.text.trim())!,
      souceActivite: souceActivite.text.trim(),
      revenuAnnuelMoyen: revenuAnnuelMoyen.text.trim(),
      autreSource: autreSource.text.trim(),
    );
  }

  Future<void> getAutresInfos() async {
    autresInfos.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseAutresInfosRepository.get()
      .then((value) {
        if(value != null){
          autresInfos.value = ResponseClassify<EntrepriseAutresInfosModel>
          .completed(EntrepriseAutresInfosModel.autresInfosFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        autresInfos.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

  // update autresInfos
  Future<void> updateAutresInfos() async {
    autresInfosAction.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await EntrepriseAutresInfosRepository.update(newAutresInfos())
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          autresInfosAction.value = ResponseClassify<String>.completed(response['success']);
          eraseFields();
          Get.back();
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          getAutresInfos();
        }
      })
      .onError((AppException error, stackTrace) {
        autresInfosAction.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }


}