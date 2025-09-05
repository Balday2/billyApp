import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/infossupplem/models/personne_infossupplem_model.dart';
import 'package:billy/features/personne/infossupplem/personne_infossupplem_controller.dart';
import 'package:billy/features/personne/infossupplem/widgets/personne_infossupplem_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:velocity_x/velocity_x.dart';

class XPersonneInfosSupplemItem extends StatelessWidget {
  const XPersonneInfosSupplemItem({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PersonneInfosSupplemController.instance;
    controller.getInfosSupplems();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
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
            PersonneInfosSupplemModel infosSupplems = controller.infosSupplems.value.data as PersonneInfosSupplemModel;
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Informations supplémentaires', style: Theme.of(context).textTheme.labelLarge),
                    const Icon(Iconsax.edit_2, size: 20.0).p(5).onInkTap(() {
                      controller.autoFillFields(infosSupplems);
                      Get.to(() => const PersonneInfosSupplemForm(toEdit: true));
                    })
                  ],
                ),
                const Divider(),
                XLineTile2(title: 'Lieu de naissance', subTitle: infosSupplems.lieuNaissance ?? ''),
                const Divider(),
                XLineTile2(title: 'Date de naissance', subTitle: infosSupplems.dateNaissance ?? ''),
                const Divider(),
                XLineTile2(title: 'Situation matrimoniale', subTitle: infosSupplems.situationMatrimoniale ?? ''),
                const Divider(),
                XLineTile2(title: 'Nationalité', subTitle: infosSupplems.nationalite ?? ''),
                const Divider(),
                XLineTile2(title: 'Genre', subTitle: infosSupplems.genre ?? ''),
                const Divider(),
                XLineTile2(title: 'Type de piece d\'identité', subTitle: infosSupplems.typePieceIdentite ?? ''),
              ],
            );
          })
          
          
        ),
      ),
    );
  }
}