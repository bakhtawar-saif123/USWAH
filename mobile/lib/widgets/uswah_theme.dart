import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UswahColors {
  static const cream = Color(0xFFF8F3EA);
  static const green = Color(0xFF124C43);
  static const purple = Color(0xFF29213F);
  static const gold = Color(0xFFC9A66B);
  static const sage = Color(0xFFB9D9B5);
  static const paleSage = Color(0xFFEAEFE7);
  static const text = Color(0xFF383631);
  static const muted = Color(0xFF77736E);
  static const border = Color(0xFFE5E0D8);
  static const white = Color(0xFFFFFFFF);
  static const terracotta = Color(0xFFC97862);
}

class UswahText {
  static TextStyle heading({double size = 26, Color color = UswahColors.purple}) =>
      GoogleFonts.playfairDisplay(
        fontSize: size, height: 1.15, color: color, fontWeight: FontWeight.w500,
      );

  static TextStyle body({double size = 13, Color color = UswahColors.muted, FontWeight weight = FontWeight.normal}) =>
      GoogleFonts.inter(fontSize: size, height: 1.45, color: color, fontWeight: weight);

  static TextStyle button() => GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white,
  );
}
