import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/autresInfos/models/entreprise_autres_infos_model.dart';
import 'package:billy/features/entreprise/autresInfos/entreprise_autres_infos_controller.dart';
import 'package:billy/features/entreprise/autresInfos/widgets/entreprise_autres_infos_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:velocity_x/velocity_x.dart';

class XEntrepriseAutresInfosItem extends StatelessWidget {
  const XEntrepriseAutresInfosItem({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EntrepriseAutresInfosController());
    controller.getAutresInfos();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() {
            if(controller.autresInfos.value.status == ResponseEnum.loading) {
              return const XCircularProgress(color: XColors.black);
            }
            else if(controller.autresInfos.value.error != null) {
              return XFetchError(error: controller.autresInfos.value.error!);
            }
            EntrepriseAutresInfosModel autresInfos = controller.autresInfos.value.data as EntrepriseAutresInfosModel;
            
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Autres informations', style: Theme.of(context).textTheme.labelLarge),
                    const Icon(Iconsax.edit_2, size: 20.0).p(5).onInkTap(() {
                      controller.autoFillFields(autresInfos);
                      Get.to(() => const EntrepriseAutresInfosForm(toEdit: true));
                    })
                  ],
                ),
                const Divider(),
                XLineTile2(title: 'Pays', subTitle: autresInfos.pays ?? ''),
                const Divider(),
                XLineTile2(title: 'Gerant expose', subTitle: autresInfos.geranExpose!.toString()),
                const Divider(),
                XLineTile2(title: 'Revenu Annuel moyen', subTitle: autresInfos.revenuAnnuelMoyen ?? ''),
                const Divider(),
                XLineTile2(title: 'Aure source', subTitle: autresInfos.autreSource ?? ''),
              ],
            );
          })
          
          
        ),
      ),
    );
  }
}