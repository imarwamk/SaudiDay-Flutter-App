import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    iconTheme: const IconThemeData(
      color: AppColors.lightContainer, 
    ),
    primaryColor: AppColors.primary,
    secondaryHeaderColor: AppColors.backgroundLight,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    brightness: Brightness.light,
    textTheme: GoogleFonts.amiriTextTheme().apply(
  bodyColor: AppColors.lightContainer, 
  displayColor: AppColors.lightContainer,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondary,
        foregroundColor: AppColors.primary,
        textStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
    ),
  );

  static final DarkTheme = ThemeData(
    iconTheme: const IconThemeData(
      color: Colors.white, 
    ),
    primaryColor: AppColors.primary,
    secondaryHeaderColor: AppColors.backgroundDark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    brightness: Brightness.dark,
    textTheme: GoogleFonts.amiriTextTheme().apply(
  bodyColor: AppColors.darkContainer, 
  displayColor: AppColors.darkContainer, 
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.secondary,
        textStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
    ),
  );
}
