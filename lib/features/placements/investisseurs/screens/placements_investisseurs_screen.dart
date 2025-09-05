import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/placements/investisseurs/placements_investisseurs_controller.dart';
import 'package:billy/features/placements/investisseurs/models/placements_investisseurs_model.dart';
import 'package:billy/features/placements/investisseurs/widgets/placements_investisseurs_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlacementsInvestisseurScreen extends StatelessWidget {
  const PlacementsInvestisseurScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PlacementsInvestisseurController());
    controller.getInvestisseurs();
    return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Column(
            children: [
              const Divider(),
              Obx(() {
                if(controller.investisseurs.value.status == ResponseEnum.loading) {
                  return const XCircularProgress(color: XColors.black);
                }
                else if(controller.investisseurs.value.error != null) {
                  return XFetchError(error: controller.investisseurs.value.error!);
                }
                List<PlacementsInvestisseurModel> investisseurs = controller.investisseurs.value.data as List<PlacementsInvestisseurModel>;
                if(investisseurs.isEmpty) {
                  return const XNoDataFound(
                    error: "Aucun placement enregistré pour le moment !",
                  );
                }
                return Column(
                  children: investisseurs.map((document) => XPlacementsInvestisseurItem(placementsInvestisseurModel: document)).toList(),
                );
              }),
            ],
          ),
    );
  }
}