import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/authentication/screens/logout/logout_screen.dart';
import 'package:billy/features/placements/placements_screen.dart';
import 'package:billy/features/wallet/models/wallet_account_model.dart';
import 'package:billy/features/wallet/wallet_controller.dart';
import 'package:billy/features/wallet/wallet_screen.dart';
import 'package:billy/home/widgets/home_tab.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WalletController());
    return  Scaffold(
      appBar: AppBar(
        title: const Text('Bonjour !', style: TextStyle(fontWeight: FontWeight.bold)),
        bottom:  PreferredSize(
          preferredSize: const Size(double.infinity, 40.0),
          child: Obx((){
            if(controller.walletAccount.value.status == ResponseEnum.completed && controller.walletAccount.value.data != null) {
              WalletAccountModel model = controller.walletAccount.value.data as WalletAccountModel;

              if(model.code != null) {
                return Padding(
                  padding: const EdgeInsets.only(left: 20, bottom: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('Numéro de dossier', style: TextStyle(color: Colors.white)),
                          const Text('|', style: TextStyle(color: Colors.white)).pSymmetric(h: 7),
                          Text(model.code!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        ],
                      ),
                      const SizedBox(height: 5),
                      const Text('Votre gestionnaire de proximité', style: TextStyle(color: Colors.white)),
                    ],
                  )
                );
              }
            }
              return const SizedBox.shrink().hide();
            }
          )
        ),
        actions: const [ LogoutScreen()],
      ),
      backgroundColor: XColors.white,
      body: Obx(() {
        if(controller.walletAccount.value.status == ResponseEnum.loading) {
          return const Padding(
            padding: EdgeInsets.all(10.0),
            child: XCircularProgress(color: XColors.black),
          );
        }
        else if(controller.walletAccount.value.error != null) {
          return XFetchError(error: controller.walletAccount.value.error!);
        }
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
                children: [
                  const XHomeTab(),
                  const SizedBox(height: XSizes.spaceBtwItems),
                  if(controller.tabIndex.value == 0) ...[
                    const WalletScreen()
                  ] else ...[
                    const PlacementsScreen()
                  ]
                ]
              )
          ),
        );
      })
    );
  }
}