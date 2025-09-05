import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';

class XFloatingActionButttonTheme {

  XFloatingActionButttonTheme._();

  /// Customizable Light Text Theme
  static FloatingActionButtonThemeData lightFloatingActionTheme = const FloatingActionButtonThemeData(
    backgroundColor: XColors.primary,
    hoverColor: Colors.black,
  );

   /// Customizable Dark Text Theme
  static FloatingActionButtonThemeData darkFloatingActionTheme = const FloatingActionButtonThemeData(
    backgroundColor: XColors.primary,
    hoverColor: Colors.black,
  );
}