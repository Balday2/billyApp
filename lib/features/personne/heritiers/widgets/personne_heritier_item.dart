import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/edit_delete_popup.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/heritiers/models/personne_heritier_model.dart';
import 'package:billy/features/personne/heritiers/personne_heritier_controller.dart';
import 'package:billy/features/personne/heritiers/screens/personne_heritier_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XPersonneHeritierItem extends StatelessWidget {
  const XPersonneHeritierItem({super.key, required this.personneHeritierModel});
  final PersonneHeritierModel personneHeritierModel;

  @override
  Widget build(BuildContext context) {
    final controller = PersonneHeritierController.instance;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${personneHeritierModel.prenom ?? ''} ${personneHeritierModel.nom ?? ''}', style: Theme.of(context).textTheme.labelLarge),
                  Obx(() {
                  if(controller.heritierAction.value.status == ResponseEnum.loading) {
                    return const XCircularProgress(color: XColors.primary, padding: 0.0);
                  } else {
                  return XEditDeletePopup(
                    edit: () {
                      controller.autoFillFields(personneHeritierModel);
                      Get.to(() => const PersonneHeritierForm(toEdit: true));
                    },
                    delete: () {
                      controller.deleteHeritier(personneHeritierModel.id!);
                    },
                  );
                }})
                ],
              ),
              const Divider(),
              XLineTile2(title: 'Téléphone', subTitle: personneHeritierModel.telephone ?? ''),
              const Divider(),
              XLineTile2(title: 'Rélation', subTitle: personneHeritierModel.natureRelation ?? ''),
            ],
          )
        ),
      ),
    );
  }
}