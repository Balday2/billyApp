import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/edit_delete_popup.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/contacts/models/personne_contact_model.dart';
import 'package:billy/features/personne/contacts/personne_contact_controller.dart';
import 'package:billy/features/personne/contacts/screens/personne_contact_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XPersonneContactItem extends StatelessWidget {
  const XPersonneContactItem({super.key, required this.personneContactModel});
  final PersonneContactModel personneContactModel;

  @override
  Widget build(BuildContext context) {
    final controller = PersonneContactController.instance;
    return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(personneContactModel.nom!, style: Theme.of(context).textTheme.labelLarge),
                  Obx(() {
                  if(controller.contactAction.value.status == ResponseEnum.loading) {
                    return const XCircularProgress(color: XColors.primary, padding: 0.0);
                  } else {
                  return XEditDeletePopup(
                    edit: () {
                      controller.autoFillFields(personneContactModel);
                      Get.to(() => const PersonneContactForm(toEdit: true));
                    },
                    delete: () {
                      controller.deleteContact(personneContactModel.id!);
                    },
                  );
                }})
                ],
              ),
              const Divider(),
              XLineTile2(title: 'Téléphone', subTitle: personneContactModel.telephone ?? ''),
              const Divider(),
              XLineTile2(title: 'Adresse', subTitle: personneContactModel.adresse ?? ''),
              const Divider(),
              XLineTile2(title: 'Email', subTitle: personneContactModel.email ?? ''),
              const Divider(),
              XLineTile2(title: 'Rélation', subTitle: personneContactModel.relation ?? ''),
              const SizedBox(height: 5),
              const Divider()
            ],
          )
    );
  }
}