import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/features/authentication/controllers/login_controller.dart';
import 'package:billy/utils/validators/validation.dart';

class XLoginForm extends StatelessWidget {
  const XLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    controller.loginFormKey = GlobalKey<FormState>();
    return Form(
        key: controller.loginFormKey,
        child: Column(
          children: [

            TextFormField(
                controller: controller.fileNumber,
                validator: (value) => XValidation.validateEmptyText('Numero du dossier'.tr, value),
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: 'Numero du dossier'.tr
                ),
            )
          ],
        ),
      );
  }
}