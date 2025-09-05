import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/edit_delete_popup.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/affiliees/models/entreprise_affiliees_model.dart';
import 'package:billy/features/entreprise/affiliees/entreprise_affiliees_controller.dart';
import 'package:billy/features/entreprise/affiliees/screens/entreprise_affiliees_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XEntrepriseAffilieesItem extends StatelessWidget {
  const XEntrepriseAffilieesItem({super.key, required this.entrepriseAffilieesModel});
  final EntrepriseAffilieesModel entrepriseAffilieesModel;

  @override
  Widget build(BuildContext context) {
    final controller = EntrepriseAffilieesController.instance;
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
                  Text(entrepriseAffilieesModel.nom!, style: Theme.of(context).textTheme.labelLarge),
                  Obx(() {
                  if(controller.affilieesAction.value.status == ResponseEnum.loading) {
                    return const XCircularProgress(color: XColors.primary, padding: 0.0);
                  } else {
                  return XEditDeletePopup(
                    edit: () {
                      controller.autoFillFields(entrepriseAffilieesModel);
                      Get.to(() => const EntrepriseAffilieesForm(toEdit: true));
                    },
                    delete: () {
                      controller.deleteAffiliees(entrepriseAffilieesModel.id!);
                    },
                  );
                }})
                ],
              ),
              const Divider(),
              XLineTile2(title: 'Téléphone', subTitle: entrepriseAffilieesModel.telephone ?? ''),
              const Divider(),
              XLineTile2(title: 'Type', subTitle: entrepriseAffilieesModel.adresse ?? ''),
              const Divider(),
              XLineTile2(title: 'Email', subTitle: entrepriseAffilieesModel.email ?? ''),
            ],
          )
        ),
      ),
    );
  }
}