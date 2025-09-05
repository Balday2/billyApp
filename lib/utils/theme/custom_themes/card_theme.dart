import 'package:flutter/material.dart';

class XCardTheme {

  XCardTheme._();

  /// Customizable Light Text Theme
  static CardTheme lightcardTheme = CardTheme(
      color: Colors.white,
       shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0.0),
      ),
      elevation: 0.0,
      margin: EdgeInsets.zero,
    );

   /// Customizable Dark Text Theme
  static CardTheme darkcardTheme = CardTheme(
      color: Colors.grey[900],
       shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0.0),
      ),
      elevation: 0.0,
      margin: EdgeInsets.zero,
    );
}