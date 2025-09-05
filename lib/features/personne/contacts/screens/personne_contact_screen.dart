import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/icon_line_tile.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/contacts/personne_contact_controller.dart';
import 'package:billy/features/personne/contacts/models/personne_contact_model.dart';
import 'package:billy/features/personne/contacts/screens/personne_contact_form.dart';
import 'package:billy/features/personne/contacts/widgets/personne_contact_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class PersonneContactScreen extends StatelessWidget {
  const PersonneContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PersonneContactController());
    controller.getContacts();
    return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: ExpandablePanel(
              header: Text('Liste des contacts', style: Theme.of(context).textTheme.labelLarge),
              collapsed: const SizedBox.shrink().hide(),
              expanded: Column(
                children: [
                  const SizedBox(height: XSizes.spaceBtwItems),
                  XIconLineTile(
                    iconRight:const Icon(Icons.add_circle, size: 30.0, color: XColors.primary),
                    title: "Ajouter un contact",
                    onPressed: () => Get.to(() => const PersonneContactForm())
                  ),
                  const Divider(),
                  Obx(() {
                    if(controller.contacts.value.status == ResponseEnum.loading) {
                      return const XCircularProgress(color: XColors.black);
                    }
                    else if(controller.contacts.value.error != null) {
                      return XFetchError(error: controller.contacts.value.error!);
                    }
                    List<PersonneContactModel> contacts = controller.contacts.value.data as List<PersonneContactModel>;
                    if(contacts.isEmpty) {
                      return const XNoDataFound();
                    }
                    
                    return Column(
                      children: contacts.map((document) => XPersonneContactItem(personneContactModel: document)).toList(),
                    );
                  }),
                ],
              ),
            )
          ),
    );

  }
}