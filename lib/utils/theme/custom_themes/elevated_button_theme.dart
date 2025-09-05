import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';

/// -- Light & Dark Elevated Button Themes
class XElevatedButtonTheme {
  XElevatedButtonTheme._(); // To avoid creating instances

  /// -- Light Theme
  static final lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0, 
      foregroundColor: Colors.white, 
      backgroundColor: XColors.primary, 
      disabledForegroundColor: Colors.grey, 
      disabledBackgroundColor: Colors.grey, 
      side: const BorderSide(color: XColors.primary), 
      padding: const EdgeInsets.symmetric(vertical: 14),
      textStyle: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600), 
      shape: RoundedRectangleBorder (borderRadius: BorderRadius.circular(12))
    )
  );

    /// -- Dart Theme
  static final darkElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0, 
      foregroundColor: Colors.white, 
      backgroundColor: XColors.primary, 
      disabledForegroundColor: Colors.grey, 
      disabledBackgroundColor: Colors.grey, 
      side: const BorderSide(color: XColors.primary), 
      padding: const EdgeInsets.symmetric(vertical: 14),
      textStyle: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600), 
      shape: RoundedRectangleBorder (borderRadius: BorderRadius.circular(12))
    )
  );
}