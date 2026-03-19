import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/providers/auth_controller.dart';
import '../../providers/creator_profile_provider.dart';
import '../../providers/creator_sessions_provider.dart';
import '../../providers/creator_tab_navigation.dart';
import '../../../../config/routes/route_names.dart';
import '../../../../data/Datamodel/datamodel.dart';
import '../../../../data/Datamodel/enums/session_status.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../widgets/creator_stats_card.dart';
import '../widgets/creator_session_card.dart';

/// Ecran #5 — Tableau de bord du créateur.
/// Affiche stats réelles, CTA créer session, réservations du jour et sessions.
class CreatorHomeScreen extends ConsumerWidget {
  const CreatorHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;
    final profile = ref.watch(creatorProfileProvider).value;
    final sessionsAsync = ref.watch(creatorSessionsProvider);

    // Données de session pour les stats (null quand en cours de chargement)
    final sessions = sessionsAsync.value;

    Future<void> onRefresh() async {
      ref.invalidate(creatorSessionsProvider);
      // Attend que le nouveau stream émette
      await ref.read(creatorSessionsProvider.future).catchError((_) => <Session>[]);
    }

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
              child: RefreshIndicator(
                onRefresh: onRefresh,
                color: AppColors.blue,
                backgroundColor: colors.surface,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: BmContentConstraint(
                    wide: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: AppDimensions.gap16),
                        CreatorStatsCard(sessions: sessions),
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
                        _SessionsSection(sessionsAsync: sessionsAsync, ref: ref),
                        const SizedBox(height: AppDimensions.sectionMarginTop),
                      ],
                    ),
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

// ── En-tête ────────────────────────────────────────────────────────────────

/// En-tête du tableau de bord créateur.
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.appTitle, style: AppTextStyles.tag(context)),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.gap4),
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

  static String _initials(String? name) {
    if (name == null || name.isEmpty) return '?';
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }
}

// ── Section générique (réservations du jour) ───────────────────────────────

/// Section avec en-tête et état vide illustré — usage : réservations du jour.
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

// ── Section sessions avec données réelles ──────────────────────────────────

/// Section "Mes sessions" connectée à creatorSessionsProvider.
/// Gère loading / erreur / liste vide / liste réelle.
class _SessionsSection extends StatelessWidget {
  const _SessionsSection({
    required this.sessionsAsync,
    required this.ref,
  });

  final AsyncValue<List<Session>> sessionsAsync;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // Si on a deja des donnees (meme pendant un refresh), les afficher
    final data = sessionsAsync.value;
    final isFirstLoad = sessionsAsync.isLoading && data == null;
    final hasError = sessionsAsync.hasError && data == null;

    final totalCount = data?.length ?? 0;
    final sectionTitle = (data != null && totalCount > 0)
        ? l10n.mySessionsWithCount(totalCount.toString())
        : l10n.mySessions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BmSectionHeader(title: sectionTitle),
        if (isFirstLoad)
          const _SessionsLoading()
        else if (hasError)
          _SessionsError(
            onRetry: () => ref.invalidate(creatorSessionsProvider),
          )
        else
          _buildSessionList(context, data ?? []),
      ],
    );
  }

  Widget _buildSessionList(BuildContext context, List<Session> all) {
    final sorted = [...all]
      ..sort((a, b) {
        if (a.status == SessionStatus.archived &&
            b.status != SessionStatus.archived) return 1;
        if (b.status == SessionStatus.archived &&
            a.status != SessionStatus.archived) return -1;
        return b.createdAt.compareTo(a.createdAt);
      });

    if (sorted.isEmpty) return const _SessionsEmpty();

    final visible = sorted.take(5).toList();
    final hasMore = sorted.length > 5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SessionsList(sessions: visible),
        if (hasMore) ...[
          const SizedBox(height: AppDimensions.gap8),
          BmGhostButton(
            label: context.l10n.viewAllSessions,
            icon: const Icon(Icons.arrow_forward, size: AppDimensions.iconSm),
            onPressed: () => context.push(RouteNames.sessionsList),
          ),
        ],
      ],
    );
  }
}

// ── États de la liste de sessions ─────────────────────────────────────────

class _SessionsLoading extends StatelessWidget {
  const _SessionsLoading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.blue,
          ),
        ),
      ),
    );
  }
}

class _SessionsError extends StatelessWidget {
  const _SessionsError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;

    return BmCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: 36, color: colors.textTertiary),
            const SizedBox(height: AppDimensions.gap8),
            Text(l10n.sessionsLoadError, style: AppTextStyles.secondary(context)),
            const SizedBox(height: AppDimensions.gap12),
            BmOutlineButton(
              label: l10n.sessionsRetry,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionsEmpty extends StatelessWidget {
  const _SessionsEmpty();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;

    return BmCard(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.event_note_outlined, size: 40, color: colors.textTertiary),
              const SizedBox(height: AppDimensions.gap12),
              Text(l10n.noSessionsYet, style: AppTextStyles.secondary(context)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionsList extends StatelessWidget {
  const _SessionsList({required this.sessions});

  final List<Session> sessions;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: sessions
          .map(
            (s) => CreatorSessionCard(
              session: s,
              onTap: () => context.push('${RouteNames.sessionDetail}/${s.id}'),
            ),
          )
          .toList(),
    );
  }
}
