import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/providers/auth_controller.dart';
import '../../providers/creator_profile_provider.dart';
import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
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
        child: SingleChildScrollView(
          child: BmContentConstraint(
            wide: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BmTopBar(
                  greeting: l10n.greetingCreator,
                  name: profile?.businessName ?? '...',
                  avatarImageUrl: profile?.businessLogoUrl,
                  actions: [
                    BmIconButton(
                      icon: const Icon(Icons.notifications_outlined),
                      onPressed: () => context.push(RouteNames.notifications),
                    ),
                    BmIconButton(
                      icon: Icon(Icons.logout, color: AppColors.red),
                      onPressed: () =>
                          ref.read(authControllerProvider.notifier).signOut(),
                    ),
                  ],
                ),
                const CreatorStatsCard(),
                const SizedBox(height: 8),
                BmPrimaryButton(
                  label: l10n.createASession,
                  icon: const Icon(Icons.add, size: 18),
                  onPressed: () => context.push(RouteNames.sessionCreate),
                ),
                const SizedBox(height: 24),
                _HomeSection(
                  title: l10n.todayReservations,
                  emptyIcon: Icons.calendar_today_outlined,
                  emptyLabel: l10n.noReservationsToday,
                ),
                const SizedBox(height: 24),
                _HomeSection(
                  title: l10n.mySessions,
                  emptyIcon: Icons.event_note_outlined,
                  emptyLabel: l10n.noSessionsYet,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BmBottomTabBar(
        currentIndex: 0,
        onTap: (_) {},
        onFabTap: () {},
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

/// Section générique avec en-tête et état vide.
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
                  const SizedBox(height: 12),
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
