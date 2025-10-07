import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData get lightTheme => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.light(
    primary: const Color(0xFF4CAF50), // Verde fresco
    secondary: const Color(0xFF2196F3), // Azul confiança
    tertiary: const Color(0xFFFF9800), // Laranja energia
    surface: const Color(0xFFF5F5F5), // Cinza claro
    error: const Color(0xFFE53935), // Vermelho erro
    onPrimary: const Color(0xFFFFFFFF), // Branco
    onSecondary: const Color(0xFFFFFFFF), // Branco
    onTertiary: const Color(0xFFFFFFFF), // Branco
    onSurface: const Color(0xFF212121), // Cinza escuro
    onError: const Color(0xFFFFFFFF), // Branco
    outline: const Color(0xFFBDBDBD), // Cinza médio
    surfaceVariant: const Color(0xFFE8F5E8), // Verde muito claro
    onSurfaceVariant: const Color(0xFF424242), // Cinza médio escuro
  ),
  brightness: Brightness.light,
  textTheme: TextTheme(
    displayLarge: GoogleFonts.inter(
      fontSize: 57.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    displayMedium: GoogleFonts.inter(
      fontSize: 45.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    displaySmall: GoogleFonts.inter(
      fontSize: 36.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    headlineLarge: GoogleFonts.inter(
      fontSize: 32.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    headlineMedium: GoogleFonts.inter(
      fontSize: 24.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    headlineSmall: GoogleFonts.inter(
      fontSize: 22.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    titleLarge: GoogleFonts.inter(
      fontSize: 22.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    titleSmall: GoogleFonts.inter(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF212121),
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF4CAF50),
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF4CAF50),
    ),
    labelSmall: GoogleFonts.inter(
      fontSize: 12.0,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF4CAF50),
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: const Color(0xFF424242),
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: const Color(0xFF424242),
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12.0,
      fontWeight: FontWeight.w400,
      color: const Color(0xFF424242),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF4CAF50),
      foregroundColor: const Color(0xFFFFFFFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF4CAF50),
      side: const BorderSide(color: Color(0xFF4CAF50)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFFF5F5F5),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  ),
  cardTheme: CardThemeData(
    color: const Color(0xFFFFFFFF),
    shadowColor: const Color(0xFF000000).withOpacity(0.1),
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: const Color(0xFF4CAF50),
    foregroundColor: const Color(0xFFFFFFFF),
    elevation: 0,
    titleTextStyle: GoogleFonts.inter(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFFFFFFF),
    ),
    iconTheme: const IconThemeData(
      color: Color(0xFFFFFFFF),
    ),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFFFFFFFF),
    selectedItemColor: Color(0xFF4CAF50),
    unselectedItemColor: Color(0xFF9E9E9E),
    elevation: 8,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF4CAF50),
    foregroundColor: Color(0xFFFFFFFF),
  ),
);

ThemeData get darkTheme => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.dark(
    primary: const Color(0xFF66BB6A), // Verde mais claro
    secondary: const Color(0xFF42A5F5), // Azul mais claro
    tertiary: const Color(0xFFFFB74D), // Laranja mais claro
    surface: const Color(0xFF212121), // Cinza escuro
    error: const Color(0xFFEF5350), // Vermelho mais claro
    onPrimary: const Color(0xFF000000), // Preto
    onSecondary: const Color(0xFF000000), // Preto
    onTertiary: const Color(0xFF000000), // Preto
    onSurface: const Color(0xFFE0E0E0), // Cinza claro
    onError: const Color(0xFF000000), // Preto
    outline: const Color(0xFF616161), // Cinza médio
    surfaceContainerHighest: const Color(0xFF2E2E2E), // Cinza escuro variante
    onSurfaceVariant: const Color(0xFFBDBDBD), // Cinza médio claro
  ),
  brightness: Brightness.dark,
  textTheme: TextTheme(
    displayLarge: GoogleFonts.inter(
      fontSize: 57.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    displayMedium: GoogleFonts.inter(
      fontSize: 45.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    displaySmall: GoogleFonts.inter(
      fontSize: 36.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    headlineLarge: GoogleFonts.inter(
      fontSize: 32.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    headlineMedium: GoogleFonts.inter(
      fontSize: 24.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    headlineSmall: GoogleFonts.inter(
      fontSize: 22.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    titleLarge: GoogleFonts.inter(
      fontSize: 22.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    titleSmall: GoogleFonts.inter(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: const Color(0xFFE0E0E0),
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF66BB6A),
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF66BB6A),
    ),
    labelSmall: GoogleFonts.inter(
      fontSize: 12.0,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF66BB6A),
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: const Color(0xFFBDBDBD),
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: const Color(0xFFBDBDBD),
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12.0,
      fontWeight: FontWeight.w400,
      color: const Color(0xFFBDBDBD),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF66BB6A),
      foregroundColor: const Color(0xFF000000),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF66BB6A),
      side: const BorderSide(color: Color(0xFF66BB6A)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF2E2E2E),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFF616161)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFF616161)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFF66BB6A), width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  ),
  cardTheme: CardThemeData(
    color: const Color(0xFF2E2E2E),
    shadowColor: const Color(0xFF000000).withOpacity(0.3),
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: const Color(0xFF66BB6A),
    foregroundColor: const Color(0xFF000000),
    elevation: 0,
    titleTextStyle: GoogleFonts.inter(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF000000),
    ),
    iconTheme: const IconThemeData(
      color: Color(0xFF000000),
    ),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF2E2E2E),
    selectedItemColor: Color(0xFF66BB6A),
    unselectedItemColor: Color(0xFF757575),
    elevation: 8,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF66BB6A),
    foregroundColor: Color(0xFF000000),
  ),
);