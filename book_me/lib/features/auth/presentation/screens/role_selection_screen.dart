import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/user_role.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../providers/auth_controller.dart';
import '../../providers/auth_provider.dart';
import '../widgets/auth_background_layout.dart';

/// Écran — Sélection du rôle (étape 4/4 du flux d'inscription).
/// Deux cartes : Créateur / Réservant. Redirige vers l'espace sélectionné.
/// Le bouton retour (déconnexion) est affiché comme BmCircleButton dans la
/// zone image de AuthBackgroundLayout, au-dessus du sheet.
class RoleSelectionScreen extends ConsumerStatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  ConsumerState<RoleSelectionScreen> createState() =>
      _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends ConsumerState<RoleSelectionScreen> {
  UserRole? _selectedRole;
  bool _isLoading = false;

  Future<void> _onBack() async {
    await ref.read(authControllerProvider.notifier).signOut();
    if (!mounted) return;
    context.go(RouteNames.login);
  }

  Future<void> _onContinue() async {
    final role = _selectedRole;
    if (role == null) return;

    final userId = ref.read(currentUserProfileProvider).value?.id;
    if (userId == null) return;

    setState(() => _isLoading = true);
    await ref.read(authControllerProvider.notifier).updateRole(userId, role);
    if (!mounted) return;
    setState(() => _isLoading = false);

    final authState = ref.read(authControllerProvider);
    if (authState.hasError) {
      context.showSnackBar(authState.error.toString(), isError: true);
      return;
    }

    if (role == UserRole.creator) {
      context.go(RouteNames.creatorHome);
    } else {
      context.go(RouteNames.bookerHome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AuthBackgroundLayout(
      sheetHeightFactor: 0.7,
      onBack: _isLoading ? null : _onBack,
      backTooltip: l10n.backToLogin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Étape 4/4
          BmScreenLabel(label: l10n.roleSelection),
          const SizedBox(height: AppDimensions.gap8),

          // Titre
          Text(l10n.roleSelectionTitle, style: AppTextStyles.h2(context)),
          const SizedBox(height: AppDimensions.gap4),

          // Sous-titre
          Text(
            l10n.roleSelectionSubtitle,
            style: AppTextStyles.bodySm(context),
          ),
          const SizedBox(height: AppDimensions.sectionMarginTop),

          // Carte Créateur
          BmRoleCard(
            icon: const Icon(Icons.storefront_outlined),
            title: l10n.iAmCreator,
            subtitle: l10n.roleCreatorDescription,
            isSelected: _selectedRole == UserRole.creator,
            onTap: () => setState(() => _selectedRole = UserRole.creator),
          ),
          const SizedBox(height: AppDimensions.cardGap),

          // Carte Réservant
          BmRoleCard(
            icon: const Icon(Icons.search_outlined),
            title: l10n.iLookForService,
            subtitle: l10n.roleBookerDescription,
            isSelected: _selectedRole == UserRole.booker,
            onTap: () => setState(() => _selectedRole = UserRole.booker),
          ),
          const SizedBox(height: AppDimensions.sectionMarginTop),

          // Bouton Continuer
          BmPrimaryButton(
            label: l10n.roleContinue,
            isLoading: _isLoading,
            isDisabled: _selectedRole == null,
            onPressed: _selectedRole == null ? null : _onContinue,
          ),
        ],
      ),
    );
  }
}
