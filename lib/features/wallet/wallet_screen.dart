import 'package:billy/features/documents/screens/document_screen.dart';
import 'package:billy/features/entreprise/entreprise_screen.dart';
import 'package:billy/features/personne/personne_screen.dart';
import 'package:billy/features/wallet/models/wallet_account_model.dart';
import 'package:billy/features/wallet/wallet_controller.dart';
import 'package:billy/home/widgets/home_card.dart';
import 'package:billy/features/wallet/screens/my_wallet_screen.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = WalletController.instance;
    return  Column(
      children: [
        XHomeCard(
          icon: XImages.wallet,
          title: 'Mon portefeuille',
          onTap: () => Get.to(() => const MyWalletScreen()),
          iconSize: 80.0,
        ),
        const SizedBox(height: XSizes.spaceBtwItems),
        XHomeCard(
          icon: XImages.card,
          title: 'Information du portefeuille',
          onTap: () {
            WalletAccountModel model = controller.walletAccount.value.data as WalletAccountModel;
            if(model.categorie == 'personne') {
              Get.to(() => const PersonneScreen());
            } else {
              Get.to(() => const EntrepriseScreen());
            }
          }
        ),
        const SizedBox(height: XSizes.spaceBtwItems),
        XHomeCard(
          icon: XImages.document,
          title: 'Document à fournir',
          onTap: () => Get.to(() => const DocumentScreen()),
        ),
      ],
    );
  }
}