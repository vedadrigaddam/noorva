
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color background = Color(0xFF05060A);
  static const Color surface = Color(0xFF111319);
  static const Color surfaceElevated = Color(0xFF23262D);
  static const Color cardBg = Color(0xFF151821);
  static const Color inputBg = Color(0xFF17191F);

  static const Color primaryText = Color(0xFFFFFFFF);
  static const Color secondaryText = Color(0xCCFFFFFF);
  static const Color mutedText = Color(0xFF848891);
  static const Color hintText = Color(0xFF5F646D);

  static const Color accent = Color(0xFFFFFFFF);
  static const Color priorityBadge = Color(0xFF2A2D35);
  static const Color borderColor = Color(0x26FFFFFF);
  static const Color softBorder = Color(0x33FFFFFF);
  static const Color guideButtonBg = Color(0xFF262A31);
  static const Color dotActive = Color(0xFFFFFFFF);
  static const Color dotInactive = Color(0x59FFFFFF);
  static const Color redAccent = Color(0xFFFF453A);

  static TextStyle get headingLarge => GoogleFonts.inter(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: primaryText,
        height: 1.15,
      );

  static TextStyle get headingMedium => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: primaryText,
        height: 1.22,
      );

  static TextStyle get bodyMedium => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: secondaryText,
        height: 1.35,
      );

  static TextStyle get bodySmall => GoogleFonts.inter(
        fontSize: 12.5,
        fontWeight: FontWeight.w400,
        color: secondaryText,
        height: 1.32,
      );

  static TextStyle get labelSmall => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: secondaryText,
        letterSpacing: 0.15,
      );

  static TextStyle get hintStyle => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: hintText,
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        colorScheme: const ColorScheme.dark(
          surface: surface,
          primary: primaryText,
          secondary: accent,
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      );
}