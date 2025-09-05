import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/infos_detaillee/models/personne_infosdetaille_model.dart';
import 'package:billy/features/personne/infos_detaillee/personne_infosdetaille_controller.dart';
import 'package:billy/features/personne/infos_detaillee/widgets/personne_infosdetaille_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:velocity_x/velocity_x.dart';

class XPersonneInfosDetailleItem extends StatelessWidget {
  const XPersonneInfosDetailleItem({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PersonneInfosDetailleController.instance;
    controller.getInfosDetailles();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() {
            if(controller.infosDetailles.value.status == ResponseEnum.loading) {
              return const XCircularProgress(color: XColors.black);
            }
            else if(controller.infosDetailles.value.error != null) {
              return XFetchError(error: controller.infosDetailles.value.error!);
            }
            PersonneInfosDetailleModel infosDetailles = controller.infosDetailles.value.data as PersonneInfosDetailleModel;
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${infosDetailles.nom ?? ''} ${infosDetailles.prenom ?? ''}', style: Theme.of(context).textTheme.labelLarge),
                    const Icon(Iconsax.edit_2, size: 20.0).p(5).onInkTap(() {
                      controller.autoFillFields(infosDetailles);
                      Get.to(() => const PersonneInfosDetailleForm(toEdit: true));
                    })
                  ],
                ),
                const Divider(),
                XLineTile2(title: 'Téléphone', subTitle: infosDetailles.telephone ?? ''),
                const Divider(),
                XLineTile2(title: 'Email', subTitle: infosDetailles.email ?? ''),
                const Divider(),
                XLineTile2(title: 'Réference', subTitle: infosDetailles.reference ?? ''),
              ],
            );
          })
          
          
        ),
      ),
    );
  }
}