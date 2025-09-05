import 'package:billy/features/placements/entreprises/screens/placements_entreprises_screen.dart';
import 'package:billy/features/placements/investisseurs/screens/placements_investisseurs_screen.dart';
import 'package:billy/features/placements/widgets/card_ui.dart';
import 'package:billy/models/token_model.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class PlacementsScreen extends StatelessWidget {
  const PlacementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TokenModel token = TokenModel.getToken();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(token.status == 'actif')...[
          const CardUI(),

          if(token.genre == "entreprise")...[
            const SizedBox(height: 20),
            'Entreprises'.text.xl.semiBold.make(),
            const PlacementsEntrepriseScreen(),
          ] else ...[
            const SizedBox(height: 20),
            'Investisseurs'.text.xl.semiBold.make(),
            const PlacementsInvestisseurScreen()
          ]
        ] else ...[
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
            color: Colors.amber[400],
            child: Row(
              children: [
                Icon(Icons.warning_sharp, color: Colors.grey[800]),
                5.widthBox,
                "Votre portefeuille n’est pas actif pour le moment !".text.xl.color( Colors.grey[800]).semiBold.make(),
              ],
            ).pSymmetric(h: 10, v: 30),
          )
        ]
      ],
    );
  }
}