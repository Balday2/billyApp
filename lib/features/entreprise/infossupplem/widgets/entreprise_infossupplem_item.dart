import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/infossupplem/models/entreprise_infossupplem_model.dart';
import 'package:billy/features/entreprise/infossupplem/entreprise_infossupplem_controller.dart';
import 'package:billy/features/entreprise/infossupplem/widgets/entreprise_infossupplem_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:velocity_x/velocity_x.dart';

class XEntrepriseInfosSupplemItem extends StatelessWidget {
  const XEntrepriseInfosSupplemItem({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EntrepriseInfosSupplemController());
    controller.getInfosSupplems();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() {
            if(controller.infosSupplems.value.status == ResponseEnum.loading) {
              return const XCircularProgress(color: XColors.black);
            }
            else if(controller.infosSupplems.value.error != null) {
              return XFetchError(error: controller.infosSupplems.value.error!);
            }
            EntrepriseInfosSupplemModel infosSupplems = controller.infosSupplems.value.data as EntrepriseInfosSupplemModel;
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Informations supplémentaires', style: Theme.of(context).textTheme.labelLarge),
                    const Icon(Iconsax.edit_2, size: 20.0).p(5).onInkTap(() {
                      controller.autoFillFields(infosSupplems);
                      Get.to(() => const EntrepriseInfosSupplemForm(toEdit: true));
                    })
                  ],
                ),
                const Divider(),
                XLineTile2(title: 'Téléphone', subTitle: infosSupplems.telephone ?? ''),
                const Divider(),
                XLineTile2(title: 'Email', subTitle: infosSupplems.email ?? ''),
                const Divider(),
                XLineTile2(title: 'La taille', subTitle: infosSupplems.taille ?? ''),
                const Divider(),
                XLineTile2(title: 'Bp', subTitle: infosSupplems.bp ?? ''),
              ],
            );
          })
          
          
        ),
      ),
    );
  }
}