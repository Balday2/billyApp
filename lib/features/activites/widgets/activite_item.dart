import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/edit_delete_popup.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/activites/activite_controller.dart';
import 'package:billy/features/activites/models/activite_model.dart';
import 'package:billy/features/activites/screens/activite_form.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class XActiviteItem extends StatelessWidget {
  const XActiviteItem({super.key, required this.activiteModel});
  final ActiviteModel activiteModel;

  @override
  Widget build(BuildContext context) {
    final controller = ActiviteController.instance;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(activiteModel.reference ?? '', style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                      Text(activiteModel.type ?? '').text.make()
                      .pSymmetric(h: 7).box.border(width: 0.5)
                      .color(XColors.orange.withOpacity(0.7)).withRounded(value: 8)
                      .make().pSymmetric(v: 5),
                      Text(activiteModel.description ?? ''),
                    ]
                  ),
                ],
              ),

              Obx(() {
                if(controller.activiteAction.value.status == ResponseEnum.loading) {
                  return const XCircularProgress(color: XColors.primary, padding: 0.0);
                } else {
                return XEditDeletePopup(
                  edit: () {
                    controller.autoFillFields(activiteModel);
                    Get.to(() => const ActiviteForm(toEdit: true));
                  },
                  delete: () {
                    controller.deleteActivite(activiteModel.id!);
                  },
                );
              }})
            ],
          )
        ),
        const Divider()
      ],
    );
  }
}