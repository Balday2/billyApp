
import 'package:billy/features/wallet/models/wallet_account_model.dart';
import 'package:billy/features/wallet/wallet_repository.dart';
import 'package:billy/models/token_model.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class WalletController extends GetxController {

  static WalletController get instance => Get.find();
  var tabIndex = 0.obs;

  @override
  void onReady() {
    super.onReady();
    get();
  }
  Rx<ResponseClassify<dynamic>> walletAccount = ResponseClassify<dynamic>.completed(null).obs;


  Future<void> get() async {
    walletAccount.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await WalletRepository.get()
      .then((value) {
        if(value != null){
          walletAccount.value = ResponseClassify<WalletAccountModel>.completed(WalletAccountModel.walletFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        walletAccount.value = ResponseClassify<String>.error(error.message);
        XHelperFunctions.when401GotoLogin(error.status);
      })
    );
  }
}