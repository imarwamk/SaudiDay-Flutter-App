import 'package:flutter/material.dart';

class AppColors {
  // 🎨 الألوان الأساسية
  static const Color primary = Color(0xff103129);       // أساسي (Primary)
  static const Color secondary = Color(0xff3f376d);     // ثانوي (Secondary)
  static const Color accent = Color(0xFFEEEEEE);   // رمادي خفيف (Accent)
  static const Color lightContainer = Color(0xff766fb2);
  static const Color darkContainer = Color(0xff136322);

  // 🎨 الألوان الملكية (من الصور)
  static const Color royalRed = Color.fromARGB(255, 148, 7, 54);     // أحمر ملكي
  static const Color royalGreen = Color.fromARGB(255, 20, 82, 51);   // أخضر ملكي
  static const Color royalPurple = Color.fromARGB(255, 69, 30, 138); // بنفسجي ملكي
  static const Color royalBlue = Color.fromARGB(255, 13, 40, 84);    // أزرق ملكي

  // 🎨 ألوان إضافية (من الأزرار) 
  static const Color accentMint = Color.fromARGB(255, 127, 220, 135); // أخضر منعش
  static const Color accentSoft = Color.fromARGB(255, 198, 228, 191); // أخضر باهت

  // 🎨 خلفيات
  static const Color backgroundLight = Color(0xff9f9bcf); 
  static const Color backgroundDark = Color(0xff103129);

  // 🎨 النصوص
  static const Color textLightPrimary = Color(0xFFEEEEEE);
  static const Color textLightSecondary = Colors.grey;
  static const Color textLight = Color(0xff766fb2);
  // 🎨 dark text
  static const Color textDarkPrimary = Colors.white;
  static const Color textDarkSecondary = Colors.grey;
  static const Color textDark = Colors.white;

  // 🎨 حالات
  static const Color success = Colors.green;
  static const Color error = Colors.red;

  // 🎨 Gradients جاهزة
  static const LinearGradient greenGradient = LinearGradient(
    colors: [
      accentSoft,
      secondary,
      accentMint,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient royalGradient = LinearGradient(
    colors: [
      royalGreen,
      royalBlue,
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
