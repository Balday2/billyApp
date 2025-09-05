import 'package:flutter/material.dart';

class XTextTheme {
  XTextTheme._();

  /// Customizable Light Text Theme
static TextTheme lightTextTheme = TextTheme (
  headlineLarge: const TextStyle().copyWith(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.black.withOpacity(0.8)), 
  headlineMedium: const TextStyle().copyWith(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black.withOpacity(0.8)), 
  headlineSmall: const TextStyle().copyWith(fontSize: 18.0, fontWeight: FontWeight.w600, color: Colors.black.withOpacity(0.8)),

  titleLarge: const TextStyle().copyWith(fontSize: 16.0, fontWeight: FontWeight.w600, color: Colors.black.withOpacity(0.8)), 
  titleMedium: const TextStyle().copyWith(fontSize: 16.0, fontWeight: FontWeight.w500, color: Colors.black.withOpacity(0.8)), 
  titleSmall: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w400, color: Colors.black.withOpacity(0.8)),

  bodyLarge: const TextStyle() .copyWith(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.black.withOpacity(0.8)), 
  bodyMedium: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.normal, color: Colors.black.withOpacity(0.8)), 
  bodySmall: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.black.withOpacity(0.8)),

  labelLarge: const TextStyle().copyWith(fontSize: 16.0, fontWeight: FontWeight.w800, color: Colors.black.withOpacity(0.8)), 
  labelMedium: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.black.withOpacity(0.8)),
  labelSmall: const TextStyle().copyWith(fontSize: 12.0, fontWeight: FontWeight.w300, color: Colors.black.withOpacity(0.8)),
);// TextTheme


/// Customizable Dark Text Theme
static TextTheme darkTextTheme = TextTheme (
  headlineLarge: const TextStyle().copyWith(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.white.withOpacity(0.8)), 
  headlineMedium: const TextStyle().copyWith(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.8)), 
  headlineSmall: const TextStyle().copyWith(fontSize: 18.0, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.8)),

  titleLarge: const TextStyle().copyWith(fontSize: 16.0, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.8)), 
  titleMedium: const TextStyle().copyWith(fontSize: 16.0, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.8)), 
  titleSmall: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w400, color: Colors.white.withOpacity(0.8)),

  bodyLarge: const TextStyle() .copyWith(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.8)), 
  bodyMedium: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.normal, color: Colors.white.withOpacity(0.8)), 
  bodySmall: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.8)),
  
  labelLarge: const TextStyle().copyWith(fontSize: 16.0, fontWeight: FontWeight.w800, color: Colors.white.withOpacity(0.8)), 
  labelMedium: const TextStyle().copyWith(fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.8)),
  labelSmall: const TextStyle().copyWith(fontSize: 12.0, fontWeight: FontWeight.w300, color: Colors.white.withOpacity(0.8)),
);
}