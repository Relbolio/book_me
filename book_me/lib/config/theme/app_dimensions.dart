import 'package:flutter/material.dart';

/// Constantes de dimensions, espacements et rayons BookMe.
/// Extraites fidèlement depuis les wireframes CSS.
class AppDimensions {
  AppDimensions._();

  // ── Breakpoints responsive ─────────────────────
  /// Seuil tablette (7 pouces+)
  static const double breakpointTablet = 600.0;
  /// Seuil desktop
  static const double breakpointDesktop = 900.0;
  /// Largeur max formulaires sur tablette
  static const double contentMaxWidth = 480.0;
  /// Largeur max contenu large (listes, cards) sur tablette
  static const double contentMaxWidthWide = 720.0;

  /// True si la largeur ecran >= 600px
  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= breakpointTablet;

  /// Padding horizontal adaptatif (16 mobile, 24 tablette)
  static double horizontalPadding(BuildContext context) =>
      isTablet(context) ? 24.0 : screenPadding;

  // ── Border Radius ──────────────────────────────
  /// Cards, conteneurs principaux (14px)
  static const double radius = 14.0;
  /// Items de liste, session items (10px)
  static const double radiusSm = 10.0;
  /// Boutons, inputs (8px)
  static const double radiusXs = 8.0;
  /// Badges, pills, slots (20px)
  static const double radiusFull = 20.0;
  /// Tab bar bottom radius (20px)
  static const double radiusTabBar = 20.0;

  // ── Espacements principaux ──────────────────────
  /// Padding horizontal de l'écran (16px)
  static const double screenPadding = 16.0;
  /// Padding interne des cards (18px)
  static const double cardPadding = 18.0;
  /// Gap entre cards (14px)
  static const double cardGap = 14.0;
  /// Gap entre items de liste (10px)
  static const double itemGap = 10.0;
  /// Gap entre icônes de la topbar (10px)
  static const double topBarIconGap = 10.0;
  /// Marge supérieure de section (24px)
  static const double sectionMarginTop = 24.0;
  /// Marge inférieure des titres (16px)
  static const double titleMarginBottom = 16.0;

  // ── Espacements génériques ──────────────────────
  static const double gap4 = 4.0;
  static const double gap6 = 6.0;
  static const double gap8 = 8.0;
  static const double gap10 = 10.0;
  static const double gap12 = 12.0;
  static const double gap14 = 14.0;
  static const double gap16 = 16.0;
  static const double gap20 = 20.0;
  static const double gap24 = 24.0;

  // ── Composants ─────────────────────────────────
  /// Hauteur des boutons primaires (padding 12px × 2 + font ~20px)
  static const double buttonHeight = 48.0;
  /// Hauteur des inputs (padding 12px × 2 + font 14px)
  static const double inputHeight = 46.0;
  /// Taille des icon buttons circulaires (38px)
  static const double iconButtonSize = 38.0;
  /// Taille des circle buttons (back, favorite) (36px)
  static const double circleButtonSize = 36.0;
  /// Taille du FAB central de la bottom tab bar (44px)
  static const double fabSize = 44.0;
  /// Rayon du FAB (14px)
  static const double fabRadius = 14.0;

  // ── Avatar ─────────────────────────────────────
  /// Avatar standard topbar (38px)
  static const double avatarSm = 38.0;
  /// Avatar medium (48px)
  static const double avatarMd = 48.0;
  /// Avatar large profil (60px)
  static const double avatarLg = 60.0;

  // ── Session Item ───────────────────────────────
  /// Icône dans les session items (42px)
  static const double sessionIconSize = 42.0;

  // ── Step Indicator ─────────────────────────────
  /// Cercle des étapes (28px)
  static const double stepCircleSize = 28.0;
  /// Hauteur des lignes entre étapes (2px)
  static const double stepLineHeight = 2.0;

  // ── Calendar ───────────────────────────────────
  /// Rayon des jours du calendrier (8px)
  static const double calDayRadius = 8.0;

  // ── Success Circle ─────────────────────────────
  static const double successCircleSize = 80.0;

  // ── Cover Image ────────────────────────────────
  static const double coverImageHeight = 200.0;

  // ── Icônes ─────────────────────────────────────
  static const double iconXs = 14.0;
  static const double iconSm = 16.0;
  static const double iconMd = 18.0;
  static const double iconLg = 20.0;
  static const double iconXl = 22.0;
  static const double iconXxl = 24.0;

  // ── Ombres ─────────────────────────────────────
  /// Ombre standard dark (adapte en fonction du mode)
  static List<BoxShadow> cardShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.08),
        blurRadius: isDark ? 24 : 12,
        offset: const Offset(0, 4),
      ),
    ];
  }

  /// Ombre bleue pour boutons primaires et éléments actifs
  static List<BoxShadow> get blueShadow => [
    BoxShadow(
      color: const Color(0xFF3B82F6).withValues(alpha: 0.35),
      blurRadius: 16,
      offset: const Offset(0, 2),
    ),
  ];

  /// Ombre bleue pour le FAB
  static List<BoxShadow> get fabShadow => [
    BoxShadow(
      color: const Color(0xFF3B82F6).withValues(alpha: 0.40),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];
}
