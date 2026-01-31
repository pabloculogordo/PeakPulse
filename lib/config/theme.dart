import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Primary Colors - Professional Gym Palette
  static const Color black = Color(0xFF000000);
  static const Color prussianBlue = Color(0xFF14213D);
  static const Color orange = Color(0xFFFCA311);
  static const Color alabasterGrey = Color(0xFFE5E5E5);
  static const Color white = Color(0xFFFFFFFF);
  
  // Extended palette
  static const Color darkGrey = Color(0xFF1A1A1A);
  static const Color mediumGrey = Color(0xFF2D2D2D);
  static const Color lightGrey = Color(0xFFF5F5F5);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [orange, Color(0xFFFFB84D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient heroGradient = LinearGradient(
    colors: [black, prussianBlue],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient darkGradient = LinearGradient(
    colors: [black, darkGrey],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Text Styles
  static TextStyle get headingXL => GoogleFonts.oswald(
    fontSize: 72,
    fontWeight: FontWeight.bold,
    color: black,
    letterSpacing: 2,
    height: 1.1,
  );
  
  static TextStyle get headingLarge => GoogleFonts.oswald(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: black,
    letterSpacing: 1,
  );
  
  static TextStyle get headingMedium => GoogleFonts.oswald(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: black,
    letterSpacing: 0.5,
  );
  
  static TextStyle get headingSmall => GoogleFonts.oswald(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: black,
  );
  
  static TextStyle get bodyLarge => GoogleFonts.roboto(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: prussianBlue,
    height: 1.6,
  );
  
  static TextStyle get bodyMedium => GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: prussianBlue,
  );
  
  static TextStyle get bodySmall => GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Color(0xFF666666),
  );
  
  static TextStyle get buttonText => GoogleFonts.oswald(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: black,
    letterSpacing: 1,
  );
  
  static TextStyle get navText => GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: white,
    letterSpacing: 0.5,
  );
  
  // Theme Data
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: white,
    primaryColor: orange,
    colorScheme: ColorScheme.light(
      primary: orange,
      secondary: prussianBlue,
      surface: white,
      onPrimary: black,
      onSecondary: white,
      onSurface: black,
    ),
    textTheme: GoogleFonts.robotoTextTheme(),
    appBarTheme: AppBarTheme(
      backgroundColor: black,
      foregroundColor: white,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: orange,
        foregroundColor: black,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        textStyle: buttonText,
        elevation: 0,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: black,
        side: const BorderSide(color: black, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        textStyle: buttonText,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: alabasterGrey,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: alabasterGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: orange, width: 2),
      ),
      labelStyle: bodyMedium,
      hintStyle: bodySmall,
    ),
    cardTheme: CardThemeData(
      color: white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 4,
      shadowColor: black.withValues(alpha: 0.1),
    ),
  );
  
  // Card decoration - Professional style
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(8),
    boxShadow: [
      BoxShadow(
        color: black.withValues(alpha: 0.08),
        blurRadius: 20,
        offset: const Offset(0, 4),
      ),
    ],
  );
  
  static BoxDecoration get darkCardDecoration => BoxDecoration(
    color: prussianBlue,
    borderRadius: BorderRadius.circular(8),
    boxShadow: [
      BoxShadow(
        color: black.withValues(alpha: 0.2),
        blurRadius: 20,
        offset: const Offset(0, 4),
      ),
    ],
  );
  
  // Orange accent decoration
  static BoxDecoration get orangeAccentDecoration => BoxDecoration(
    color: orange,
    borderRadius: BorderRadius.circular(4),
  );
  
  // Hero section decoration with image overlay style
  static BoxDecoration heroSectionDecoration(String? imageUrl) => BoxDecoration(
    color: black,
    image: imageUrl != null ? DecorationImage(
      image: NetworkImage(imageUrl),
      fit: BoxFit.cover,
      colorFilter: ColorFilter.mode(
        black.withValues(alpha: 0.4),
        BlendMode.darken,
      ),
    ) : null,
  );
}
