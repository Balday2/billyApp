import 'package:billy/features/placements/investisseurs/models/placements_investisseurs_model.dart';
import 'package:billy/features/placements/investisseurs/screens/placements_investisseurs_details.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class XPlacementsInvestisseurItem extends StatelessWidget {
  const XPlacementsInvestisseurItem({super.key, required this.placementsInvestisseurModel});
  final PlacementsInvestisseurModel placementsInvestisseurModel;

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
                    width: 4.0,
                    color: XHelperFunctions.getColorFromStatut(placementsInvestisseurModel.status ?? '')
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
                            Text(placementsInvestisseurModel.secteur ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(placementsInvestisseurModel.reference ?? ''),
                            Text(placementsInvestisseurModel.garantie ?? ''),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(placementsInvestisseurModel.amortissement ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                            Text(placementsInvestisseurModel.amortissement ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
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
      Get.to(() => PlacementsInvestisseurDetails(uuid: placementsInvestisseurModel.uuid!));
    });
  }
}