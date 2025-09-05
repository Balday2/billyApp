import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/wallet/wallet_controller.dart';
import 'package:billy/features/wallet/models/wallet_account_model.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XWalletAccount extends StatelessWidget {
  const XWalletAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = WalletController.instance;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mon compte', style: Theme.of(context).textTheme.labelLarge),
            const Divider(),
            Obx(() {
              if(controller.walletAccount.value.status == ResponseEnum.loading) {
                return const Padding(
                  padding: EdgeInsets.all(10.0),
                  child: XCircularProgress(color: XColors.black),
                );
              }
              else if(controller.walletAccount.value.error != null) {
                return XFetchError(error: controller.walletAccount.value.error!);
              }
              WalletAccountModel model = controller.walletAccount.value.data as WalletAccountModel;
              return Column(
                children: [
                  XLineTile2(title: 'Numéro du dossier', subTitle: model.code!),
                  const Divider(),
                  XLineTile2(title: 'Nature', subTitle: model.nature!),
                  const Divider(),
                  XLineTile2(title: 'Signature', subTitle: model.signature!),
                  const Divider(),
                  XLineTile2(title: 'Type', subTitle: model.type!),
                  const Divider(),
                  XLineTile2(title: 'Genre', subTitle: model.genre!),
                  const Divider(),
                  XLineTile2(title: 'Catégorie', subTitle: model.categorie!),
                ],
              );
            })
          ],
        ),
      ),
    );
  }
}