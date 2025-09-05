import 'package:billy/models/token_model.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velocity_x/velocity_x.dart';

class CardUI extends StatelessWidget {
  const CardUI({super.key});

  @override
  Widget build(BuildContext context) {
    TokenModel token = TokenModel.getToken();
    
    return Center(
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset(
              XImages.billyCard,
              width: Get.width,
              fit: BoxFit.cover
            )
          ),
          Positioned(
            top: 0,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20, left: 30),
                  child: 'PORTEFEUILLE\n${token.genre!.toUpperCase()}'
                    .text.xl.white.extraBold.make()
                ),
              ],
            )
          ),

          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                8.heightBox,
                Text(
                  token.numeroCompte != null
                    ? token.numeroCompte!
                    : 'XXXX-XXXX-XXXX-XXXX',
                    style: GoogleFonts.oxanium(),
                ).text.white.xl4.extraBlack.widest.makeCentered(),

                Text(
                  token.nom!.toUpperCase(),
                  style: GoogleFonts.roboto(
                    textStyle: const TextStyle(
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  overflow: TextOverflow.ellipsis,
                ).text.gray400.xl2.extraBold.wider.makeCentered(),
              ],
            ),
          ),
        ],
      )
      
    );
  }
}
