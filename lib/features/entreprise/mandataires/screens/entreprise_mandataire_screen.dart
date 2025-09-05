import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/icon_line_tile.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/entreprise/mandataires/entreprise_mandataire_controller.dart';
import 'package:billy/features/entreprise/mandataires/models/entreprise_mandataire_model.dart';
import 'package:billy/features/entreprise/mandataires/screens/entreprise_mandataire_form.dart';
import 'package:billy/features/entreprise/mandataires/widgets/entreprise_mandataire_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class EntrepriseMandataireScreen extends StatelessWidget {
  const EntrepriseMandataireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EntrepriseMandataireController());
    controller.getMandataires();
    return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: ExpandablePanel(
              header: Text('Liste des mandataires', style: Theme.of(context).textTheme.labelLarge),
              collapsed: const SizedBox.shrink().hide(),
              expanded: Column(
                children: [
                  const SizedBox(height: XSizes.spaceBtwItems),
                  XIconLineTile(
                    iconRight:const Icon(Icons.add_circle, size: 30.0, color: XColors.primary),
                    title: "Ajouter un mandataire",
                    onPressed: () => Get.to(() => const EntrepriseMandataireForm())
                  ),
                  const Divider(),
                  Obx(() {
                    if(controller.mandataires.value.status == ResponseEnum.loading) {
                      return const XCircularProgress(color: XColors.black);
                    }
                    else if(controller.mandataires.value.error != null) {
                      return XFetchError(error: controller.mandataires.value.error!);
                    }
                    List<EntrepriseMandataireModel> mandataires = controller.mandataires.value.data as List<EntrepriseMandataireModel>;
                    if(mandataires.isEmpty) {
                      return const XNoDataFound();
                    }
                    return Column(
                      children: mandataires.map((document) => XEntrepriseMandataireItem(entrepriseMandataireModel: document)).toList(),
                    );
                  }),
                ],
              ),
            )
          ),
    );

  }
}