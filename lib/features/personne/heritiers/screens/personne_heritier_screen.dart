import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/icon_line_tile.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/heritiers/personne_heritier_controller.dart';
import 'package:billy/features/personne/heritiers/models/personne_heritier_model.dart';
import 'package:billy/features/personne/heritiers/screens/personne_heritier_form.dart';
import 'package:billy/features/personne/heritiers/widgets/personne_heritier_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class PersonneHeritierScreen extends StatelessWidget {
  const PersonneHeritierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PersonneHeritierController());
    controller.getHeritiers();
    return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: ExpandablePanel(
              header: Text('Liste heritiers', style: Theme.of(context).textTheme.labelLarge),
              collapsed: const SizedBox.shrink().hide(),
              expanded: Column(
                children: [
                  const SizedBox(height: XSizes.spaceBtwItems),
                  XIconLineTile(
                    iconRight:const Icon(Icons.add_circle, size: 30.0, color: XColors.primary),
                    title: "Ajouter un heritier",
                    onPressed: () => Get.to(() => const PersonneHeritierForm())
                  ),
                  const Divider(),
                  Obx(() {
                    if(controller.heritiers.value.status == ResponseEnum.loading) {
                      return const XCircularProgress(color: XColors.black);
                    }
                    else if(controller.heritiers.value.error != null) {
                      return XFetchError(error: controller.heritiers.value.error!);
                    }
                    List<PersonneHeritierModel> heritiers = controller.heritiers.value.data as List<PersonneHeritierModel>;
                    if(heritiers.isEmpty) {
                      return const XNoDataFound();
                    }
                    
                    return Column(
                      children: heritiers.map((document) => XPersonneHeritierItem(personneHeritierModel: document)).toList(),
                    );
                  }),
                ],
              ),
            )
          ),
    );

  }
}