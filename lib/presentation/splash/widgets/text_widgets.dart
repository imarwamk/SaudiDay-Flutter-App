import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final int? maxLines;
  final TextOverflow? overflow;
  final FontStyle? fontStyle;

  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.white,
    this.maxLines,
    this.overflow,
    this.fontStyle,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle style = GoogleFonts.amiri(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      fontStyle: fontStyle,
    );

    return Text(
      text,
      style: style,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class TextWidgets {
  static Widget heading(String text, copyWith, {Color? color, double? fontSize, FontWeight? fontWeight}) {
    return CustomText(
      text: text,
      fontSize: fontSize ?? 26,
      fontWeight: fontWeight ?? FontWeight.bold,
      color: color ?? Colors.white,
    );
  }

  static Widget subHeading(String text, {Color? color, double? fontSize, FontWeight? fontWeight}) {
    return CustomText(
      text: text,
      fontSize: fontSize ?? 20,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color ?? (Colors.white),
    );
  }

  static Widget bodyText(String text, Color white,
      {Color? color,
      double? fontSize,
      FontWeight? fontWeight,
      int? maxLines,
      TextOverflow? overflow,
      required TextAlign textAlign}) {
    return CustomText(
      text: text,
      fontSize: fontSize ?? 16,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color ?? Colors.white,
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.ellipsis,
    );
  }
}
