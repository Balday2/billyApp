
import 'dart:convert';

import 'package:billy/features/authentication/controllers/login_controller.dart';
import 'package:billy/features/authentication/models/entreprise_create_model.dart';
import 'package:billy/features/authentication/models/personnal_create_model.dart';
import 'package:billy/features/authentication/models/wallet_create_model.dart';
import 'package:billy/features/authentication/screens/login/login_screen.dart';
import 'package:billy/utils/constants/enums.dart';
import 'package:get/get.dart';
import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/authentication/repositories/register_repository.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class RegisterController extends GetxController {
  static RegisterController get instance => Get.find();

  Rx<ResponseClassify<String?>> authStatus = ResponseClassify<String?>.completed(null).obs;
  Rx<int> currentStep = 0.obs;
  Rx<int> registerStepsLength = 9.obs;
  Rx<WalletCreateModel> walletCreateModel = WalletCreateModel.empty().obs;
  Rx<PersonnalCreateModel> personnalCreateModel = PersonnalCreateModel.empty().obs;
  Rx<EntrepriseCreateModel> entrepriseCreateModel = EntrepriseCreateModel.empty().obs;


  

  void increaseStep() {
    if(currentStep.value < registerStepsLength.value){
      currentStep.value++;
      // when currentStep.value == registerStepsLength.value
      // the LoadingStep will be launched 
    }

    if(currentStep.value == registerStepsLength.value){
      register();
    }
  }


  Map fillFields(){
    Map data = {
      ...walletCreateModel.value.toJson(),
    };
    if(walletCreateModel.value.categorie == WalletCategoryEnum.personne.name){
      data.addAll(personnalCreateModel.value.toJson());
    } else {
      data.addAll(entrepriseCreateModel.value.toJson());
    }
    return data;
  }

  



  Future<void> register() async {
    // use personnalCreateModel if categorie == 'personne' else entrepriseCreateModel
    Map data = fillFields();

    authStatus.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await RegisterRepository.register(data)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          authStatus.value = ResponseClassify<String>.completed(response['success']);
          XLoaders.successSnackBar(title: 'Information', message: response['success']);
          currentStep.value = 0;
          LoginController.instance.fileNumber.text = response['code'];
          Get.offAll(() => const LoginScreen());
          LoginController.instance.loginWithFileNumber();
        }
      })
      .onError((AppException error, stackTrace) {
        authStatus.value = ResponseClassify<String>.error(error.message);
        currentStep.value = 0;
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }

}