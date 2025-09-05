import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/infos_detaillee/models/entreprise_infos_detaillee_model.dart';
import 'package:billy/features/entreprise/infos_detaillee/entreprise_infos_detaillee_controller.dart';
import 'package:billy/features/entreprise/infos_detaillee/widgets/entreprise_infos_detaillee_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:velocity_x/velocity_x.dart';

class XEntrepriseInfosDetailleeItem extends StatelessWidget {
  const XEntrepriseInfosDetailleeItem({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EntrepriseInfosDetailleeController());
    controller.get();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() {
            if(controller.infosDetaillees.value.status == ResponseEnum.loading) {
              return const Padding(
                padding: EdgeInsets.all(10.0),
                child: XCircularProgress(color: XColors.black),
              );
            }
            else if(controller.infosDetaillees.value.error != null) {
              return XFetchError(error: controller.infosDetaillees.value.error!);
            }
            EntrepriseInfosDetailleeModel model = controller.infosDetaillees.value.data as EntrepriseInfosDetailleeModel;
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Informations detaillées', style: Theme.of(context).textTheme.labelLarge),
                    const Icon(Iconsax.edit_2, size: 20.0).p(5).onInkTap(() {
                      controller.autoFillFields(model);
                      Get.to(() => const EntrepriseInfosDetailleForm(toEdit: true));
                    })
                  ],
                ),
                const Divider(),
                XLineTile2(title: 'Réference', subTitle: model.reference ?? ''),
                const Divider(),
                XLineTile2(title: 'Nom', subTitle: model.nom ?? ''),
                const Divider(),
                XLineTile2(title: 'Adressse', subTitle: model.adresse ?? ''),
                const Divider(),
                XLineTile2(title: 'Rccm', subTitle: model.rccm ?? ''),
              ],
            );
          })
        ),
      ),
    );
  }
}