import 'package:flutter/material.dart';

/// Palette de couleurs BookMe — dark + light mode.
/// Utilisation : AppColors.of(context).surface
abstract class AppColors {
  // Couleur d'accentuation commune aux deux modes
  static const blue = Color(0xFF3B82F6);
  static const blueHover = Color(0xFF2563EB);
  static const indigo = Color(0xFF6366F1);

  // Couleurs sémantiques (identiques dans les deux modes)
  static const green = Color(0xFF22C55E);
  static const amber = Color(0xFFF59E0B);
  static const red = Color(0xFFEF4444);

  /// Retourne la palette contextuelle selon le mode actif.
  static AppColorsScheme of(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.dark
        ? const AppColorsDark()
        : const AppColorsLight();
  }

  // Couleurs avec opacité — dark mode
  static Color get blueDimDark => const Color(0xFF3B82F6).withValues(alpha: 0.15);
  static Color get blueGlowDark => const Color(0xFF3B82F6).withValues(alpha: 0.30);
  static Color get greenDimDark => const Color(0xFF22C55E).withValues(alpha: 0.15);
  static Color get amberDimDark => const Color(0xFFF59E0B).withValues(alpha: 0.15);
  static Color get redDimDark => const Color(0xFFEF4444).withValues(alpha: 0.15);

  // Couleurs avec opacité — light mode
  static Color get blueDimLight => const Color(0xFF3B82F6).withValues(alpha: 0.08);
  static Color get blueGlowLight => const Color(0xFF3B82F6).withValues(alpha: 0.15);
  static Color get greenDimLight => const Color(0xFF22C55E).withValues(alpha: 0.08);
  static Color get amberDimLight => const Color(0xFFF59E0B).withValues(alpha: 0.08);
  static Color get redDimLight => const Color(0xFFEF4444).withValues(alpha: 0.08);
}

/// Interface de la palette contextuelle
abstract class AppColorsScheme {
  // Surfaces
  Color get background;
  Color get surface;
  Color get surfaceElevated;

  // Texte
  Color get textPrimary;
  Color get textSecondary;
  Color get textTertiary;

  // Bordures / glassmorphisme
  Color get glass;
  Color get glassBorder;

  // Opacités sémantiques
  Color get blueDim;
  Color get blueGlow;
  Color get greenDim;
  Color get amberDim;
  Color get redDim;
}

/// Palette dark mode (référence wireframes)
class AppColorsDark implements AppColorsScheme {
  const AppColorsDark();

  @override Color get background => const Color(0xFF0F172A);
  @override Color get surface => const Color(0xFF1E293B);
  @override Color get surfaceElevated => const Color(0xFF273548);
  @override Color get textPrimary => const Color(0xFFFFFFFF);
  @override Color get textSecondary => const Color(0xFF94A3B8);
  @override Color get textTertiary => const Color(0xFF64748B);
  @override Color get glass => const Color(0xFF1E293B).withValues(alpha: 0.65);
  @override Color get glassBorder => const Color(0xFFFFFFFF).withValues(alpha: 0.08);
  @override Color get blueDim => const Color(0xFF3B82F6).withValues(alpha: 0.15);
  @override Color get blueGlow => const Color(0xFF3B82F6).withValues(alpha: 0.30);
  @override Color get greenDim => const Color(0xFF22C55E).withValues(alpha: 0.15);
  @override Color get amberDim => const Color(0xFFF59E0B).withValues(alpha: 0.15);
  @override Color get redDim => const Color(0xFFEF4444).withValues(alpha: 0.15);
}

/// Palette light mode (dérivée du dark, mêmes accents)
class AppColorsLight implements AppColorsScheme {
  const AppColorsLight();

  @override Color get background => const Color(0xFFF8FAFC);
  @override Color get surface => const Color(0xFFFFFFFF);
  @override Color get surfaceElevated => const Color(0xFFF1F5F9);
  @override Color get textPrimary => const Color(0xFF0F172A);
  @override Color get textSecondary => const Color(0xFF475569);
  @override Color get textTertiary => const Color(0xFF64748B);
  @override Color get glass => const Color(0xFFFFFFFF).withValues(alpha: 0.80);
  @override Color get glassBorder => const Color(0xFF000000).withValues(alpha: 0.06);
  @override Color get blueDim => const Color(0xFF3B82F6).withValues(alpha: 0.08);
  @override Color get blueGlow => const Color(0xFF3B82F6).withValues(alpha: 0.15);
  @override Color get greenDim => const Color(0xFF22C55E).withValues(alpha: 0.08);
  @override Color get amberDim => const Color(0xFFF59E0B).withValues(alpha: 0.08);
  @override Color get redDim => const Color(0xFFEF4444).withValues(alpha: 0.08);
}
