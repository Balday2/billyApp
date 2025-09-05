import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/icon_line_tile.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/affiliees/entreprise_affiliees_controller.dart';
import 'package:billy/features/entreprise/affiliees/models/entreprise_affiliees_model.dart';
import 'package:billy/features/entreprise/affiliees/screens/entreprise_affiliees_form.dart';
import 'package:billy/features/entreprise/affiliees/widgets/entreprise_affiliees_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class EntrepriseAffilieesScreen extends StatelessWidget {
  const EntrepriseAffilieesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EntrepriseAffilieesController());
    controller.getAffilieess();
    return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: ExpandablePanel(
              header: Text('Liste des entreprise affiliées', style: Theme.of(context).textTheme.labelLarge),
              collapsed: const SizedBox.shrink().hide(),
              expanded: Column(
                children: [
                  const SizedBox(height: XSizes.spaceBtwItems),
                  XIconLineTile(
                    iconRight:const Icon(Icons.add_circle, size: 30.0, color: XColors.primary),
                    title: "Ajouter une affiliation",
                    onPressed: () => Get.to(() => const EntrepriseAffilieesForm())
                  ),
                  const Divider(),
                  Obx(() {
                    if(controller.affiliees.value.status == ResponseEnum.loading) {
                      return const XCircularProgress(color: XColors.black);
                    }
                    else if(controller.affiliees.value.error != null) {
                      return XFetchError(error: controller.affiliees.value.error!);
                    }
                    List<EntrepriseAffilieesModel> affiliees = controller.affiliees.value.data as List<EntrepriseAffilieesModel>;
                    if(affiliees.isEmpty) {
                      return const XNoDataFound();
                    }
                    
                    return Column(
                      children: affiliees.map((document) => XEntrepriseAffilieesItem(entrepriseAffilieesModel: document)).toList(),
                    );
                  }),
                ],
              ),
            )
          ),
    );

  }
}