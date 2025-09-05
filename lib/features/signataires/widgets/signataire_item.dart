import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/edit_delete_popup.dart';
import 'package:billy/common/widgets/images/rounded_image.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/signataires/models/signataire_model.dart';
import 'package:billy/features/signataires/screens/signataire_form.dart';
import 'package:billy/features/signataires/signataire_controller.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class XSignataireItem extends StatelessWidget {
  const XSignataireItem({super.key, required this.signataireModel});
  final SignataireModel signataireModel;

  @override
  Widget build(BuildContext context) {
    final controller = SignataireController.instance;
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
                  const XRoundedImage(
                    imageUrl: '', //XConstants.uri+signataire.photo!,
                    fit: BoxFit.cover,
                    size: XSizes.avatarSm,
                    isNetworkImage: true,
                  ),
                  const SizedBox(width: XSizes.spaceBtwItems/2),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(signataireModel.nom ?? '', style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                      Text(signataireModel.type ?? '').text.make()
                      .pSymmetric(h: 7).box.border(width: 0.5)
                      .color(XColors.accent.withOpacity(0.7))
                      .withRounded(value: 8).make().pSymmetric(v: 5),
                      Text(signataireModel.email ?? ''),
                      Text(signataireModel.telephone ?? ''),
                    ]
                  ),
                ],
              ),

              Obx(() {
                if(controller.signataireAction.value.status == ResponseEnum.loading) {
                  return const XCircularProgress(color: XColors.primary, padding: 0.0);
                } else {
                return XEditDeletePopup(
                  edit: () {
                    controller.autoFillFields(signataireModel);
                    Get.to(() => const SignataireForm(toEdit: true));
                  },
                  delete: () {
                    controller.deleteSignataire(signataireModel.id!);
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