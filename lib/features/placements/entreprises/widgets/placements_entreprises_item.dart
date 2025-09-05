import 'package:billy/features/placements/entreprises/models/placements_entreprises_model.dart';
import 'package:billy/features/placements/entreprises/screens/placements_entreprises_details.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class XPlacementsEntrepriseItem extends StatelessWidget {
  const XPlacementsEntrepriseItem({super.key, required this.placementsEntrepriseModel});
  final PlacementsEntrepriseModel placementsEntrepriseModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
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
                children: [
                  Container(
                    height: Get.width/8,
                    width: 3.0,
                    color: XHelperFunctions.getColorFromStatut(placementsEntrepriseModel.status ?? '')
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    flex: 3,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(placementsEntrepriseModel.secteur ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(placementsEntrepriseModel.reference ?? ''),
                            Text(placementsEntrepriseModel.garantie ?? ''),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(placementsEntrepriseModel.amortissement ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                            Text(placementsEntrepriseModel.amortissement ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
              const Divider()
            ],
          )
        ),
      ),
    ).onInkTap(() {
      Get.to(() => PlacementsEntrepriseDetails(uuid: placementsEntrepriseModel.uuid!));
    });
  }
}