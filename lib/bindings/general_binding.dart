
import 'package:billy/features/wallet/wallet_controller.dart';
import 'package:get/get.dart';
import 'package:billy/features/authentication/controllers/login_controller.dart';

class GeneralBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(LoginController());
    Get.lazyPut(() => WalletController());
  }
}