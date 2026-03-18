import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/buttons/bm_primary_button.dart';
import '../../../auth/providers/auth_controller.dart';

/// Ecran #5 — Accueil Createur
/// - Liste de mes sessions (grille ou liste)
/// - Bouton "Creer une session" (CTA principal)
/// - Apercu des reservations du jour
/// - Stats rapides : reservations a venir, solde total
class CreatorHomeScreen extends ConsumerWidget {
  const CreatorHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer le contenu complet de l'ecran
    return Scaffold(
      backgroundColor: AppColors.of(context).background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.creatorHome,
                style: AppTextStyles.h2(context),
              ),
              const SizedBox(height: AppDimensions.sectionMarginTop),
              // CTA principal — creation de session
              BmPrimaryButton(
                label: context.l10n.createASession,
                icon: const Icon(Icons.add, color: Colors.white, size: AppDimensions.iconLg),
                onPressed: () => context.push(RouteNames.sessionCreate),
              ),
              const SizedBox(height: AppDimensions.gap16),
              // Bouton provisoire de deconnexion
              ElevatedButton.icon(
                onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
                icon: const Icon(Icons.logout),
                label: const Text('Se deconnecter'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
