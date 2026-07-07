import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ══════════════════════════════════════════════════════════
//  AulaVirtual — Tema global
//  Paleta: verde SENA (#39A900) + azul oscuro + blanco
// ══════════════════════════════════════════════════════════

class AppColors {
  // Verdes SENA
  static const Color senaGreen      = Color(0xFF39A900);
  static const Color senaGreenDark  = Color(0xFF2D8600);
  static const Color senaGreenLight = Color(0xFFE8F5E9);

  // Azules (estudiante)
  static const Color studentBlue    = Color(0xFF1A237E);
  static const Color studentBlueBg  = Color(0xFFE8EAF6);

  // Verdes (docente)
  static const Color teacherGreen   = Color(0xFF1B5E20);
  static const Color teacherGreenBg = Color(0xFFE8F5E9);

  // Morados (admin)
  static const Color adminPurple    = Color(0xFF311B92);
  static const Color adminPurpleBg  = Color(0xFFEDE7F6);

  // Neutros
  static const Color background     = Color(0xFFF5F5F5);
  static const Color cardWhite      = Color(0xFFFFFFFF);
  static const Color textDark       = Color(0xFF212121);
  static const Color textGrey       = Color(0xFF757575);
  static const Color divider        = Color(0xFFE0E0E0);

  // Acento
  static const Color accent         = Color(0xFFFF6F00);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.senaGreen,
      primary: AppColors.senaGreen,
      secondary: AppColors.studentBlue,
    ),
    textTheme: GoogleFonts.dmSansTextTheme(),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.senaGreen,
      foregroundColor: Colors.white,
      elevation: 4,
      titleTextStyle: GoogleFonts.dmSans(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.senaGreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        textStyle: GoogleFonts.dmSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.divider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.divider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.senaGreen, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardWhite,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}
