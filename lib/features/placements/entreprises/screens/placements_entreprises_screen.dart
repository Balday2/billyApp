import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/placements/entreprises/placements_entreprises_controller.dart';
import 'package:billy/features/placements/entreprises/models/placements_entreprises_model.dart';
import 'package:billy/features/placements/entreprises/widgets/placements_entreprises_item.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlacementsEntrepriseScreen extends StatelessWidget {
  const PlacementsEntrepriseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PlacementsEntrepriseController());
    controller.getEntreprises();
    return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Column(
            children: [
              const Divider(),
              Obx(() {
                if(controller.entreprises.value.status == ResponseEnum.loading) {
                  return const XCircularProgress(color: XColors.black);
                }
                else if(controller.entreprises.value.error != null) {
                  return XFetchError(error: controller.entreprises.value.error!);
                }
                List<PlacementsEntrepriseModel> entreprises = controller.entreprises.value.data as List<PlacementsEntrepriseModel>;
                if(entreprises.isEmpty) {
                  return const XNoDataFound(
                    error: "Aucun placement enregistré pour le moment !",
                  );
                }
                return Column(
                  children: entreprises.map((document) => XPlacementsEntrepriseItem(placementsEntrepriseModel: document)).toList(),
                );
              }),
            ],
          ),
    );
  }
}