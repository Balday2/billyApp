import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:billy/utils/theme/custom_themes/input_decoration_theme.dart';
import 'package:billy/utils/theme/custom_themes/app_bar_theme.dart';
import 'package:billy/utils/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:billy/utils/theme/custom_themes/bottombar_theme.dart';
import 'package:billy/utils/theme/custom_themes/card_theme.dart';
import 'package:billy/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:billy/utils/theme/custom_themes/chip_theme.dart';
import 'package:billy/utils/theme/custom_themes/divider_theme.dart';
import 'package:billy/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:billy/utils/theme/custom_themes/floating_action_button_theme.dart';
import 'package:billy/utils/theme/custom_themes/icon_theme.dart';
import 'package:billy/utils/theme/custom_themes/outlined_button_theme.dart';
import 'package:billy/utils/theme/custom_themes/text_theme.dart';



class XAppTheme {
  XAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: false, 
    fontFamily: 'Poppins', 
    brightness: Brightness.light, 
    primaryColor: XColors.primary, 
    textTheme: XTextTheme.lightTextTheme,
    chipTheme: XChipTheme.lightChipTheme,
    checkboxTheme: XCheckBoxTheme.lightCheckboxTheme,
    bottomSheetTheme: XBottomSheetTheme.lightBottomSheetTheme,
    outlinedButtonTheme: XOutlinedButtonTheme.lightOutlinedButtonTheme,
    appBarTheme: XAppBarTheme.lightAppBarTheme,
    elevatedButtonTheme: XElevatedButtonTheme.lightElevatedButtonTheme,
    cardTheme: XCardTheme.lightcardTheme, 
    bottomNavigationBarTheme: XBottomBarTheme.lightBottomBarTheme,
    scaffoldBackgroundColor: XColors.scaffoldWhite,
    dividerTheme: XDividerTheme.lightDividerTheme,
    iconTheme: XIconTheme.lightIconTheme,
    floatingActionButtonTheme: XFloatingActionButttonTheme.lightFloatingActionTheme,
    inputDecorationTheme: XInputDecorationTheme.lightInputDecorationTheme,
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(Colors.transparent),
        foregroundColor: MaterialStateProperty.all(XColors.primary),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: false, 
    fontFamily: 'Poppins', 
    brightness: Brightness.dark, 
    primaryColor: XColors.primary, 
    textTheme: XTextTheme.darkTextTheme,
    chipTheme: XChipTheme.darkChipTheme,
    checkboxTheme: XCheckBoxTheme.darkCheckboxTheme,
    bottomSheetTheme: XBottomSheetTheme.darkBottomSheetTheme,
    outlinedButtonTheme: XOutlinedButtonTheme.darkOutlinedButtonTheme,
    appBarTheme: XAppBarTheme.darkAppBarTheme,
    elevatedButtonTheme: XElevatedButtonTheme.darkElevatedButtonTheme,
    cardTheme: XCardTheme.darkcardTheme, 
    bottomNavigationBarTheme: XBottomBarTheme.darkBottomBarTheme,
    scaffoldBackgroundColor: Colors.black, 
    dividerTheme: XDividerTheme.darkDividerTheme,
    iconTheme: XIconTheme.darkIconTheme,
    floatingActionButtonTheme: XFloatingActionButttonTheme.darkFloatingActionTheme,
    inputDecorationTheme: XInputDecorationTheme.darkInputDecorationTheme
  );
}