import 'package:flutter/material.dart';

class XBottomBarTheme {

  XBottomBarTheme._();

  /// Customizable Light Text Theme
  static BottomNavigationBarThemeData lightBottomBarTheme = BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.black,
      selectedLabelStyle:const TextStyle().copyWith(fontSize: 12.0, fontWeight: FontWeight.w300),
      unselectedLabelStyle:const TextStyle().copyWith(fontSize: 12.0, fontWeight: FontWeight.w300),
    );

   /// Customizable Dark Text Theme
  static BottomNavigationBarThemeData darkBottomBarTheme = BottomNavigationBarThemeData(
      backgroundColor: Colors.grey[900],
      selectedItemColor: Colors.grey[100],
      unselectedItemColor:Colors.grey[500],
      selectedLabelStyle:const TextStyle().copyWith(fontSize: 12.0, fontWeight: FontWeight.w300),
      unselectedLabelStyle:const TextStyle().copyWith(fontSize: 12.0, fontWeight: FontWeight.w300),
    );
}