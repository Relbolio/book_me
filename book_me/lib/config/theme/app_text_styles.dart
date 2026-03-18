import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

/// Styles typographiques BookMe — DM Sans, tous les styles définis.
/// Les couleurs sont contextuelles (mode dark/light via AppColors.of(context)).
/// Utilisation : AppTextStyles.h2(context)
class AppTextStyles {
  AppTextStyles._();

  /// Facteur d'echelle headings sur tablette (+12%)
  static double _headingScale(BuildContext context) =>
      AppDimensions.isTablet(context) ? 1.12 : 1.0;

  static TextStyle _base({
    required double size,
    required FontWeight weight,
    double? letterSpacing,
    double? height,
  }) =>
      GoogleFonts.dmSans(
        fontSize: size,
        fontWeight: weight,
        letterSpacing: letterSpacing,
        height: height,
      );

  // ── Headings ────────────────────────────────────
  /// h2 : 20px (22.4px tablette), weight 700
  static TextStyle h2(BuildContext context) => _base(
        size: 20 * _headingScale(context), weight: FontWeight.w700,
      ).copyWith(color: AppColors.of(context).textPrimary);

  /// h3 : 16px (17.9px tablette), weight 700
  static TextStyle h3(BuildContext context) => _base(
        size: 16 * _headingScale(context), weight: FontWeight.w700,
      ).copyWith(color: AppColors.of(context).textPrimary);

  // ── Body ────────────────────────────────────────
  /// body : 14px, weight 400
  static TextStyle body(BuildContext context) => _base(size: 14, weight: FontWeight.w400).copyWith(
        color: AppColors.of(context).textPrimary,
      );

  /// body medium : 14px, weight 500
  static TextStyle bodyMedium(BuildContext context) => _base(size: 14, weight: FontWeight.w500).copyWith(
        color: AppColors.of(context).textPrimary,
      );

  /// body semibold : 14px, weight 600
  static TextStyle bodySemibold(BuildContext context) => _base(size: 14, weight: FontWeight.w600).copyWith(
        color: AppColors.of(context).textPrimary,
      );

  /// body-sm : 13px, weight 400
  static TextStyle bodySm(BuildContext context) => _base(size: 13, weight: FontWeight.w400).copyWith(
        color: AppColors.of(context).textSecondary,
      );

  /// body-xs : 11.5px, weight 400
  static TextStyle bodyXs(BuildContext context) => _base(size: 11.5, weight: FontWeight.w400).copyWith(
        color: AppColors.of(context).textTertiary,
      );

  // ── Labels ──────────────────────────────────────
  /// label : 12px, weight 600
  static TextStyle label(BuildContext context) => _base(size: 12, weight: FontWeight.w600).copyWith(
        color: AppColors.of(context).textSecondary,
      );

  /// tag : 10px, weight 700, uppercase, letter-spacing 1.2
  static TextStyle tag(BuildContext context) => _base(
        size: 10,
        weight: FontWeight.w700,
        letterSpacing: 1.2,
      ).copyWith(color: AppColors.blue);

  /// tab-label : 10px, weight 600
  static TextStyle tabLabel(BuildContext context) => _base(size: 10, weight: FontWeight.w600).copyWith(
        color: AppColors.of(context).textTertiary,
      );

  // ── Prix ────────────────────────────────────────
  /// price : 14px, weight 700
  static TextStyle price(BuildContext context) => _base(size: 14, weight: FontWeight.w700).copyWith(
        color: AppColors.of(context).textPrimary,
      );

  // ── Stat Value ──────────────────────────────────
  /// stat-value : 22px, weight 700
  static TextStyle statValue(BuildContext context) => _base(size: 22, weight: FontWeight.w700).copyWith(
        color: AppColors.of(context).textPrimary,
      );

  /// stat-label : 11px, weight 400
  static TextStyle statLabel(BuildContext context) => _base(size: 11, weight: FontWeight.w400).copyWith(
        color: AppColors.of(context).textTertiary,
      );

  // ── Utilitaires ─────────────────────────────────
  /// Texte secondaire générique (steel)
  static TextStyle secondary(BuildContext context) => _base(size: 14, weight: FontWeight.w400).copyWith(
        color: AppColors.of(context).textSecondary,
      );

  /// Texte tertiaire générique (steel-light)
  static TextStyle tertiary(BuildContext context) => _base(size: 13, weight: FontWeight.w400).copyWith(
        color: AppColors.of(context).textTertiary,
      );

  /// Badge text : 11px, weight 600
  static TextStyle badge({Color? color}) => _base(size: 11, weight: FontWeight.w600).copyWith(
        color: color,
      );

  /// Greeting subtitle : 13px
  static TextStyle greetingSub(BuildContext context) => _base(size: 13, weight: FontWeight.w400).copyWith(
        color: AppColors.of(context).textSecondary,
      );

  /// Greeting name : 17px, weight 700
  static TextStyle greetingName(BuildContext context) => _base(size: 17, weight: FontWeight.w700).copyWith(
        color: AppColors.of(context).textPrimary,
      );
}
