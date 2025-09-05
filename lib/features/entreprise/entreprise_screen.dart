import 'package:billy/features/entreprise/affiliees/screens/entreprise_affiliees_screen.dart';
import 'package:billy/features/entreprise/autresInfos/widgets/entreprise_autres_infos_item.dart';
import 'package:billy/features/entreprise/infos_detaillee/widgets/entreprise_infos_detaillee_item.dart';
import 'package:billy/features/entreprise/infossupplem/widgets/entreprise_infossupplem_item.dart';
import 'package:billy/features/entreprise/mandataires/screens/entreprise_mandataire_screen.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EntrepriseScreen extends StatelessWidget {
  const EntrepriseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entreprise')),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            XEntrepriseInfosDetailleeItem(),
            XEntrepriseAutresInfosItem(),
            XEntrepriseInfosSupplemItem(),
            SizedBox(height: XSizes.spaceBtwItems),
            EntrepriseMandataireScreen(),
            SizedBox(height: XSizes.spaceBtwItems),
            EntrepriseAffilieesScreen(),

            SizedBox(height: XSizes.spaceBtwSections)
          ],
        ),
      ),
    );
  }
}