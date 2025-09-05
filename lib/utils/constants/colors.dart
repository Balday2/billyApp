import 'package:flutter/material.dart';

class XColors {

  XColors._();

  // App Basic Colors
  static const Color primary = Color(0xFFBF0A17);
  static const Color secondary = Color(0xFFB10A0A);
  static const Color tertiary = Color(0xFF860E0B);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color accent = Color(0xFFb0c7ff);
  static const Color orange = Color.fromARGB(255, 245, 181, 32);


  ///scaffold color [white]
  static Color scaffoldWhite = const Color.fromARGB(255, 237, 242, 254);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color (0xFF6C757D);
  static const Color textWhite = Colors.white;

  // Gradient Colors
  static const Gradient linerGradient = LinearGradient(
    begin: Alignment (0.0, 0.0), end: Alignment(0.707, -0.707),
    colors: [
      Color(0xffff9a9e),
      Color (0xfffad0c4),
      Color (0xfffad0c4),
    ]
  ); // LinearGradient

  // Background Colors
  static const Color light = Color (0xFFF6F6F6);
  static const Color dark = Color (0xFF272727);
  static const Color primaryBackground = Color (0xFFF3F5FF);

  // Background Container Colors
  static const Color lightContainer = Color(0xFFF6F6F6) ;
  static Color darkContainer = XColors.white.withOpacity(0.1);

  // Button Colors
  static const Color buttonPrimary = Color (0xFF4b68ff);
  static const Color buttonSecondary = Color(0xFF6C757D);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border Colors
  static const Color borderPrimary = Color(0xFFD9D9D9) ;
  static const Color borderSecondary = Color (0x00ffe666);

  // Neutral Shades
  static const Color darkerGrey = Color(0xFF4F4F4F) ;
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0x0ffe00e0);
  static const Color softGrey = Color (0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF9F9F9);
}