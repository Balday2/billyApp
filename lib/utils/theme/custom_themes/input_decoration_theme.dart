import 'package:flutter/material.dart';
import 'package:billy/utils/constants/colors.dart';

class XInputDecorationTheme {

  XInputDecorationTheme._();

  /// Customizable Light Text Theme
  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorStyle: const TextStyle(color: Colors.red, fontSize: 13.0, letterSpacing: 0.5, fontWeight: FontWeight.w400),
    errorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 0.2),
      borderRadius: BorderRadius.all(Radius.circular(10.0))
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey[800]!, width: 0.2),
      borderRadius: const BorderRadius.all(Radius.circular(10.0))
    ),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: XColors.primary, width: 0.2),
      borderRadius: BorderRadius.all(Radius.circular(10.0))
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: XColors.primary, width: 0.2),
      borderRadius: BorderRadius.all(Radius.circular(10.0))
    ),
    labelStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 13.0, color: Colors.grey[500]!),
  );

   /// Customizable Dark Text Theme
  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorStyle: const TextStyle(color: Colors.red, fontSize: 13.0, letterSpacing: 0.5, fontWeight: FontWeight.w400),
    errorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 0.2),
      borderRadius: BorderRadius.all(Radius.circular(10.0))
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey[800]!, width: 0.2),
      borderRadius: const BorderRadius.all(Radius.circular(10.0))
    ),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: XColors.primary, width: 0.2),
      borderRadius: BorderRadius.all(Radius.circular(10.0))
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: XColors.primary, width: 0.2),
      borderRadius: BorderRadius.all(Radius.circular(10.0))
    ),
    labelStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 13.0, color: Colors.grey[500]!),
  );
}