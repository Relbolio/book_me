import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Thème principal BookMe — dark + light, Material 3.
/// Usage : MaterialApp(theme: AppTheme.light, darkTheme: AppTheme.dark, themeMode: ThemeMode.system)
class AppTheme {
  AppTheme._();

  // ── Dark Theme ────────────────────────────────────
  static ThemeData get dark {
    const colors = AppColorsDark();
    return _build(
      brightness: Brightness.dark,
      colors: colors,
      scaffoldBg: const Color(0xFF0F172A),
      systemOverlayStyle: SystemUiOverlayStyle.light,
    );
  }

  // ── Light Theme ───────────────────────────────────
  static ThemeData get light {
    const colors = AppColorsLight();
    return _build(
      brightness: Brightness.light,
      colors: colors,
      scaffoldBg: const Color(0xFFF8FAFC),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    );
  }

  // ── Builder interne ───────────────────────────────
  static ThemeData _build({
    required Brightness brightness,
    required AppColorsScheme colors,
    required Color scaffoldBg,
    required SystemUiOverlayStyle systemOverlayStyle,
  }) {
    final textTheme = GoogleFonts.dmSansTextTheme(
      brightness == Brightness.dark
          ? ThemeData.dark().textTheme
          : ThemeData.light().textTheme,
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.blue,
      onPrimary: const Color(0xFFFFFFFF),
      secondary: AppColors.indigo,
      onSecondary: const Color(0xFFFFFFFF),
      error: AppColors.red,
      onError: const Color(0xFFFFFFFF),
      surface: colors.surface,
      onSurface: colors.textPrimary,
      surfaceContainerHighest: colors.surfaceElevated,
      outline: colors.glassBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: textTheme,

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: systemOverlayStyle,
        titleTextStyle: GoogleFonts.dmSans(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: colors.textPrimary,
        ),
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blue,
          foregroundColor: const Color(0xFFFFFFFF),
          elevation: 0,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Outlined Button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.blue,
          side: const BorderSide(color: AppColors.blue),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.blue,
          textStyle: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: colors.glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: colors.glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
        ),
        hintStyle: GoogleFonts.dmSans(color: colors.textTertiary, fontSize: 14),
        labelStyle: GoogleFonts.dmSans(
          color: colors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Card
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: colors.glassBorder),
        ),
        margin: const EdgeInsets.only(bottom: 14),
      ),

      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: colors.glassBorder),
        ),
        labelStyle: GoogleFonts.dmSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color: colors.glassBorder,
        thickness: 1,
        space: 28,
      ),

      // Bottom Navigation Bar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: AppColors.blue,
        unselectedItemColor: const Color(0xFF64748B),
        elevation: 0,
        selectedLabelStyle: GoogleFonts.dmSans(
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.dmSans(
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Icon
      iconTheme: IconThemeData(color: colors.textSecondary, size: 22),

      // Switch
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.blue
              : colors.textTertiary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.blue.withValues(alpha: 0.30)
              : colors.glassBorder,
        ),
      ),
    );
  }
}
