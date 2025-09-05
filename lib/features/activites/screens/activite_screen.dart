import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/icon_line_tile.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/activites/activite_controller.dart';
import 'package:billy/features/activites/models/activite_model.dart';
import 'package:billy/features/activites/screens/activite_form.dart';
import 'package:billy/features/activites/widgets/activite_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class ActiviteScreen extends StatelessWidget {
  const ActiviteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ActiviteController());
    controller.getActivites();
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ExpandablePanel(
          header: Text('Liste des activités', style: Theme.of(context).textTheme.labelLarge),
          collapsed: const SizedBox.shrink().hide(),
          expanded: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: XSizes.spaceBtwItems),
              XIconLineTile(
                iconRight:const Icon(Icons.add_circle, size: 30.0, color: XColors.primary),
                title: "Ajouter une nouvelle activité",
                onPressed: () => Get.to(() => const ActiviteForm())
              ),
              const Divider(),
              Obx(() {
                if(controller.activites.value.status == ResponseEnum.loading) {
                  return const XCircularProgress(color: XColors.black);
                }
                else if(controller.activites.value.error != null) {
                  return XFetchError(error: controller.activites.value.error!);
                }
                List<ActiviteModel> activites = controller.activites.value.data as List<ActiviteModel>;
                if(activites.isEmpty) {
                  return const XNoDataFound();
                }
                return Column(
                  children: activites.map((activite) => XActiviteItem(activiteModel: activite)).toList(),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}