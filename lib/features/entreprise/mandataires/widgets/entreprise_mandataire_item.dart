import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/edit_delete_popup.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/mandataires/models/entreprise_mandataire_model.dart';
import 'package:billy/features/entreprise/mandataires/entreprise_mandataire_controller.dart';
import 'package:billy/features/entreprise/mandataires/screens/entreprise_mandataire_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XEntrepriseMandataireItem extends StatelessWidget {
  const XEntrepriseMandataireItem({super.key, required this.entrepriseMandataireModel});
  final EntrepriseMandataireModel entrepriseMandataireModel;

  @override
  Widget build(BuildContext context) {
    final controller = EntrepriseMandataireController.instance;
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
                  Text(entrepriseMandataireModel.nom!, style: Theme.of(context).textTheme.labelLarge),
                  Obx(() {
                    if(controller.mandataireAction.value.status == ResponseEnum.loading) {
                      return const XCircularProgress(color: XColors.primary, padding: 0.0);
                    } else {
                    return XEditDeletePopup(
                      edit: () {
                        controller.autoFillFields(entrepriseMandataireModel);
                        Get.to(() => const EntrepriseMandataireForm(toEdit: true));
                      },
                      delete: () {
                        controller.deleteMandataire(entrepriseMandataireModel.id!);
                      },
                    );
                  }})
                ],
              ),
              const Divider(),
              XLineTile2(title: 'Téléphone', subTitle: entrepriseMandataireModel.telephone ?? ''),
              const Divider(),
              XLineTile2(title: 'Type', subTitle: entrepriseMandataireModel.type ?? ''),
              const Divider(),
              XLineTile2(title: 'Email', subTitle: entrepriseMandataireModel.email ?? ''),
            ],
          )
        ),
      ),
    );
  }
}