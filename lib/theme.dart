import 'package:flutter/material.dart';

import 'dart:ui' show FontFeature;

import 'package:google_fonts/google_fonts.dart';

class ImadStoreTheme {
  // COLORS
  static const Color background = Color(0xFF0C1511);
  static const Color surfaceLow = Color(0xFF141D19);
  static const Color surfaceCard = Color(0xFF18221D);
  static const Color surfaceHigh = Color(0xFF232C28);

  static const Color primary = Color(0xFF4BE277);
  static const Color onPrimary = Color(0xFF003915);
  static const Color secondary = Color(0xFFFFB95F);

  static const Color onSurface = Color(0xFFDBE5DE);
  static const Color onSurfaceMuted = Color(0xFFBCCBB9);
  static const Color outline = Color(0xFF3D4A3D);
  static const Color error = Color(0xFFFFB4AB);

  // TEXT STYLES

  static final TextStyle displaySmall = GoogleFonts.alata(
    fontSize: 28,
    height: 34 / 28,
    color: onSurface,
  );

  static final TextStyle headlineSmall = GoogleFonts.alata(
    fontSize: 22,
    height: 28 / 22,
    color: onSurface,
  );

  static final TextStyle titleMedium = GoogleFonts.instrumentSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: onSurface,
  );

  static final TextStyle bodyMedium = GoogleFonts.instrumentSans(
    fontSize: 14,
    color: onSurfaceMuted,
  );

  static final TextStyle labelLarge = GoogleFonts.instrumentSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: onSurface,
  );

  // PRICE / SKU / NUMBERS

  static TextStyle monoPrice({double size = 14, Color color = primary}) {
    return GoogleFonts.redHatMono(
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: color,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  // THEME DATA

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,

      colorScheme: const ColorScheme.dark(
        primary: primary,
        onPrimary: onPrimary,
        secondary: secondary,
        onSecondary: Color(0xFF472A00),
        surface: surfaceCard,
        onSurface: onSurface,
        outline: outline,
        error: error,
      ),

      textTheme: GoogleFonts.instrumentSansTextTheme(ThemeData.dark().textTheme)
          .copyWith(
            displaySmall: displaySmall,
            headlineSmall: headlineSmall,
            titleMedium: titleMedium,
            bodyMedium: bodyMedium,
            labelLarge: labelLarge,
          ),

      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: outline),
        ),
      ),
    );
  }
}
