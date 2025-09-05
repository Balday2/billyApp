import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/features/authentication/controllers/login_controller.dart';
import 'package:iconsax/iconsax.dart';

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    return IconButton(
        onPressed: () {
          Get.dialog(
            AlertDialog(
              title: const Text('Déconnexion'),
              content: const Text('Voulez-vous vous deconnecter?'),
              actions: [
                TextButton(
                  onPressed: () => Get.back(),
                  child: const Text('Annuler'),
                ),
                TextButton(
                  onPressed: () => controller.logoutUser(),
                  child: const Text('Continuer'),
                ),
              ],
            ),
          );
        },
        icon: const Icon(Iconsax.logout, size: 25.0,),
    );
  }

}