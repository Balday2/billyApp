
import 'dart:convert';

import 'package:billy/home/home_screen.dart';
import 'package:billy/features/authentication/screens/login/otp_screen.dart';
import 'package:billy/models/token_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/authentication/repositories/login_repository.dart';
import 'package:billy/features/authentication/screens/login/login_screen.dart';
import 'package:billy/features/authentication/screens/onboarding/onboarding.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';
import 'package:billy/utils/constants/constants.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  Rx<ResponseClassify<String?>> loginStatus = ResponseClassify<String?>.completed(null).obs;

  final fileNumber = TextEditingController(); 
  Rx<String> token = ''.obs;
  Rx<String> accessToken = ''.obs;
  Rx<String> password = ''.obs;
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  @override
  void onReady() {
    checkUserToken();
    super.onReady();
  }



  // check if user has a valide token 
  checkUserToken() async {
    final token = TokenModel.getToken().token;
    final deviceStorage = GetStorage();
    deviceStorage.writeIfNull(XConstants.isFirstTime, true);
    await Future.delayed(5.seconds, (){
      if(token != null) {
        Get.offAll(() => const HomeScreen());
      }
      else if(deviceStorage.read(XConstants.isFirstTime) != true) {
        Get.offAll(() => const LoginScreen());
      } else {
        Get.offAll(() => const OnboardingScreen());
      }
    });
  }


  Future<void> verifyOtp() async {
    loginStatus.value = ResponseClassify<String?>.loading();
    var data = {
      'token': token.value,
      'password': password.value
    };
    ResponseClassify<dynamic>.completed(
      await LoginRepository.verifyOtp(data)
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          loginStatus.value = ResponseClassify<String>.completed(null);
          TokenModel  token = TokenModel(
            token: response['access_token'], 
            genre: response['genre'],
            nom: response['nom'],
            code: response['code'],
            status: response['status'],
            numeroCompte: response['numero_compte']
          );
          TokenModel.setToken(token);
          Get.offAll(() => const HomeScreen());
        }
      })
      .onError((AppException error, stackTrace) {
        loginStatus.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }


  Future<void> loginWithFileNumber([resendOtp = false]) async {
    loginStatus.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await LoginRepository.login({'code': fileNumber.text.trim()})
      .then((value) {
        if(value != null){
          final response = jsonDecode(value);
          fileNumber.clear();
          token.value = response['token'];
          password.value = '';
          loginStatus.value = ResponseClassify<String>.completed(null);
          if(resendOtp){
            XLoaders.successSnackBar(title: 'Information', message: 'Message renvoyé avec succès');
          } else {
            Get.offAll(() => const OtpScreen());
          }
        }
      })
      .onError((AppException error, stackTrace) {
        loginStatus.value = ResponseClassify<String>.error(error.message);
        XLoaders.errorSnackBar(title: "Erreur", message: error.message);
      })
    );
  }


  Future<void> logoutUser() async {
    try {
      TokenModel.removeToken();
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      XLoaders.errorSnackBar(title: "Erreur", message: e.toString());
    }
  }
}