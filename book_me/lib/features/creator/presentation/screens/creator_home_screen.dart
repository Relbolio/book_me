import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/providers/auth_controller.dart';
import '../../providers/creator_profile_provider.dart';
import '../../providers/creator_tab_navigation.dart';
import '../../../../config/routes/route_names.dart';
import '../../../../data/Datamodel/datamodel.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../widgets/creator_stats_card.dart';

/// Ecran #5 — Tableau de bord du créateur.
/// Affiche stats, CTA créer session, réservations du jour et sessions.
class CreatorHomeScreen extends ConsumerWidget {
  const CreatorHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;
    final profile = ref.watch(creatorProfileProvider).value;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CreatorHeader(
              profile: profile,
              onNotificationsTap: () =>
                  context.push(RouteNames.notifications),
              onLogoutTap: () =>
                  ref.read(authControllerProvider.notifier).signOut(),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: BmContentConstraint(
                  wide: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: AppDimensions.gap16),
                      const CreatorStatsCard(),
                      const SizedBox(height: AppDimensions.gap8),
                      BmPrimaryButton(
                        label: l10n.createASession,
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: () =>
                            context.push(RouteNames.sessionCreate),
                      ),
                      const SizedBox(height: AppDimensions.sectionMarginTop),
                      _HomeSection(
                        title: l10n.todayReservations,
                        emptyIcon: Icons.calendar_today_outlined,
                        emptyLabel: l10n.noReservationsToday,
                      ),
                      const SizedBox(height: AppDimensions.sectionMarginTop),
                      _HomeSection(
                        title: l10n.mySessions,
                        emptyIcon: Icons.event_note_outlined,
                        emptyLabel: l10n.noSessionsYet,
                      ),
                      const SizedBox(height: AppDimensions.sectionMarginTop),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BmBottomTabBar(
        currentIndex: CreatorTabNavigation.currentIndex(context),
        onTap: (index) => CreatorTabNavigation.onTabTap(context, index),
        onFabTap: () => CreatorTabNavigation.onFabTap(context),
        tabs: [
          BmTabItem(icon: Icons.home_outlined, label: l10n.tabHome),
          BmTabItem(
            icon: Icons.calendar_month_outlined,
            label: l10n.tabBookings,
          ),
          BmTabItem(icon: Icons.bar_chart_outlined, label: l10n.tabStats),
          BmTabItem(icon: Icons.person_outline, label: l10n.tabProfile),
        ],
      ),
    );
  }
}

// ── En-tête unifiée — branding + salutation + actions ────────────────────────

/// En-tête du tableau de bord créateur.
/// Affiche le label de marque "BookMe", la salutation avec le nom du profil,
/// et les boutons d'action (notifications, déconnexion).
/// Un séparateur glassBorder en bas sépare proprement l'en-tête du contenu.
class _CreatorHeader extends StatelessWidget {
  const _CreatorHeader({
    required this.profile,
    required this.onNotificationsTap,
    required this.onLogoutTap,
  });

  final CreatorProfile? profile;
  final VoidCallback onNotificationsTap;
  final VoidCallback onLogoutTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;
    final hPad = AppDimensions.horizontalPadding(context);

    return Container(
      decoration: BoxDecoration(
        color: colors.background,
        border: Border(
          bottom: BorderSide(color: colors.glassBorder, width: 1),
        ),
      ),
      padding: EdgeInsets.fromLTRB(hPad, 10, hPad, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Ligne de marque : tag "BookMe" + indicateur actif à droite
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.appTitle, style: AppTextStyles.tag(context)),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.gap4),
          // Salutation + avatar + actions
          Row(
            children: [
              BmAvatar(
                initials: _initials(profile?.businessName),
                imageUrl: profile?.businessLogoUrl,
              ),
              const SizedBox(width: AppDimensions.gap12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.greetingCreator,
                      style: AppTextStyles.greetingSub(context),
                    ),
                    Text(
                      profile?.businessName ?? '…',
                      style: AppTextStyles.greetingName(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.gap8),
              BmIconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: onNotificationsTap,
              ),
              const SizedBox(width: AppDimensions.topBarIconGap),
              BmIconButton(
                icon: const Icon(Icons.logout, color: AppColors.red),
                onPressed: onLogoutTap,
              ),
            ],
          ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }

  // Extrait les deux premières lettres du nom métier pour l'avatar.
  static String _initials(String? name) {
    if (name == null || name.isEmpty) return '?';
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }
}

// ── Section générique ─────────────────────────────────────────────────────────

/// Section avec en-tête et état vide illustré.
class _HomeSection extends StatelessWidget {
  const _HomeSection({
    required this.title,
    required this.emptyIcon,
    required this.emptyLabel,
  });

  final String title;
  final IconData emptyIcon;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BmSectionHeader(title: title),
        BmCard(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(emptyIcon, size: 40, color: colors.textTertiary),
                  const SizedBox(height: AppDimensions.gap12),
                  Text(emptyLabel, style: AppTextStyles.secondary(context)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
