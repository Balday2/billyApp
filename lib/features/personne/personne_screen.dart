import 'package:billy/features/personne/contacts/screens/personne_contact_screen.dart';
import 'package:billy/features/personne/heritiers/screens/personne_heritier_screen.dart';
import 'package:billy/features/personne/infos_detaillee/personne_infosdetaille_controller.dart';
import 'package:billy/features/personne/infos_detaillee/widgets/personne_infosdetaille_item.dart';
import 'package:billy/features/personne/infossupplem/personne_infossupplem_controller.dart';
import 'package:billy/features/personne/infossupplem/widgets/personne_infossupplem_item.dart';
import 'package:billy/home/widgets/home_card.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonneScreen extends StatelessWidget {
  const PersonneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PersonneInfosDetailleController());
    Get.put(PersonneInfosSupplemController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personne'),
      ),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            children: [
              XPersonneInfosDetailleItem(),
              XPersonneInfosSupplemItem(),
              SizedBox(height: XSizes.spaceBtwItems),
              PersonneContactScreen(),
              SizedBox(height: XSizes.spaceBtwItems),
              PersonneHeritierScreen(),
              SizedBox(height: XSizes.spaceBtwItems),

            ],
          ),
        ),
      ),
    );
  }
}