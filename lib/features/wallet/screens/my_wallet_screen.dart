import 'package:billy/features/signataires/screens/signataire_screen.dart';
import 'package:billy/features/wallet/screens/wallet_account.dart';
import 'package:billy/features/activites/screens/activite_screen.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class MyWalletScreen extends StatelessWidget {
  const MyWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon portefeuille')
      ),
      body: const SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(10.0),
              child: Column(
                children: [
                  XWalletAccount(),
                  SizedBox(height: XSizes.spaceBtwItems),
                  SignataireScreen(),
                  SizedBox(height: XSizes.spaceBtwItems),
                  ActiviteScreen()
                ],
              ),
            ),
          )
    );
  }
}