import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';

/// Layout d'arriere-plan pour les ecrans d'authentification.
/// Affiche une image en fond et un conteneur style bottom sheet a 70%.
class AuthBackgroundLayout extends StatelessWidget {
  const AuthBackgroundLayout({
    super.key,
    required this.child,
    this.sheetHeightFactor = 0.70,
  });

  /// Contenu scrollable du formulaire affiché dans le panneau inférieur.
  final Widget child;

  /// Proportion de l'ecran occupee par le sheet (0.70 par defaut, 0.85 pour signup).
  final double sheetHeightFactor;

  double get _sheetHeightFactor => sheetHeightFactor;
  static const double _sheetRadius = 24.0;
  static const double _gradientHeight = 80.0;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: Stack(
        children: [
          // ── Image de fond plein ecran ──────────────────────
          Positioned.fill(
            child: Image.asset(
              'assets/images/auth_background.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: colors.surface),
            ),
          ),

          // ── Degrade de fusion entre image et panneau ───────
          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.of(context).size.height * _sheetHeightFactor - _gradientHeight,
            height: _gradientHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.background.withValues(alpha: 0.0),
                    colors.background.withValues(alpha: 0.6),
                  ],
                ),
              ),
            ),
          ),

          // ── Panneau style bottom sheet (70% hauteur) ────────
          Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: _sheetHeightFactor,
              widthFactor: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(_sheetRadius),
                    topRight: Radius.circular(_sheetRadius),
                  ),
                  border: Border(
                    top: BorderSide(color: colors.glassBorder, width: 1.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.20),
                      blurRadius: 24,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.screenPadding,
                    AppDimensions.sectionMarginTop,
                    AppDimensions.screenPadding,
                    AppDimensions.sectionMarginTop,
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
