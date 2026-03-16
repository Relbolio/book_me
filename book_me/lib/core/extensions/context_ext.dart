import 'package:flutter/material.dart';
import 'package:book_me/l10n/app_localizations.dart';
import 'package:book_me/shared/widgets/feedback/bm_snack_bar.dart';

/// Extensions utilitaires sur BuildContext
extension ContextExt on BuildContext {
  /// Acces rapide aux traductions (ex: context.l10n.login)
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Acces rapide au ThemeData
  ThemeData get theme => Theme.of(this);

  /// Acces rapide au ColorScheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Acces rapide au TextTheme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Taille de l'ecran
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Largeur de l'ecran
  double get screenWidth => MediaQuery.sizeOf(this).width;

  /// Hauteur de l'ecran
  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// Padding systeme (safe area)
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);

  /// Afficher un SnackBar stylise (success par defaut, error si isError: true)
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    ScaffoldMessenger.of(this).showSnackBar(
      buildBmSnackBar(
        context: this,
        message: message,
        variant: isError ? BmSnackBarVariant.error : BmSnackBarVariant.success,
      ),
    );
  }

  /// Afficher un SnackBar avec variante specifique (success / error / info)
  void showBmSnackBar(
    String message, {
    BmSnackBarVariant variant = BmSnackBarVariant.info,
  }) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    ScaffoldMessenger.of(this).showSnackBar(
      buildBmSnackBar(context: this, message: message, variant: variant),
    );
  }
}
