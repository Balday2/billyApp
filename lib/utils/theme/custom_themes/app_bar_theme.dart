
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class XAppBarTheme {

  XAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: XColors.primary,
    foregroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    actionsIconTheme: IconThemeData(color: Colors.white, size: 20.0),
    iconTheme: IconThemeData(color: Colors.white, size: 20.0),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: Colors.white)
  );

  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: XColors.primary,
    foregroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    actionsIconTheme: IconThemeData(color: Colors.white,  size: 20.0),
    iconTheme: IconThemeData(color: Colors.white,  size: 20.0),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: Colors.white)
  );
}