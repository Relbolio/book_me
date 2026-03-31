/// Ecran #16 — Accueil Reservant (Exploration)
/// App bar fixe, contenu scrollable avec pull-to-refresh.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/buttons/bm_icon_button.dart';
import '../../../../shared/widgets/feedback/bm_badge.dart';
import '../../../../shared/widgets/inputs/bm_search_bar.dart';
import '../../../../shared/widgets/layout/bm_bottom_tab_bar.dart';
import '../../../../shared/widgets/layout/bm_content_constraint.dart';
import '../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../shared/widgets/media/bm_avatar.dart';
import '../../../auth/providers/auth_controller.dart';
import '../../../auth/providers/auth_provider.dart';
import '../../providers/booker_tab_navigation.dart';
import '../../providers/featured_sessions_provider.dart';
import '../../providers/search_provider.dart';
import '../widgets/booker_featured_section.dart';
// TODO V2 : import '../widgets/booker_nearby_section.dart';
import '../widgets/category_grid.dart';

class BookerHomeScreen extends ConsumerWidget {
  const BookerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = AppColors.of(context);
    final profile = ref.watch(currentUserProfileProvider).value;
    final userName = profile != null
        ? '${profile.firstName} ${profile.lastName}'.trim()
        : '';

    Future<void> onRefresh() async {
      ref.invalidate(featuredSessionsProvider);
    }

    final tabs = [
      BmTabItem(icon: Icons.home_outlined, label: l10n.tabHome),
      BmTabItem(icon: Icons.calendar_today_outlined, label: l10n.tabReservations),
      BmTabItem(icon: Icons.favorite_border, label: l10n.tabFavorites),
      BmTabItem(icon: Icons.person_outline, label: l10n.tabProfile),
    ];

    return Scaffold(
      backgroundColor: colors.background,
      bottomNavigationBar: BmBottomTabBar(
        tabs: tabs,
        currentIndex: BookerTabNavigation.currentIndex(context),
        onTap: (i) => BookerTabNavigation.onTabTap(context, i),
        onFabTap: () => BookerTabNavigation.onFabTap(context),
        fabIcon: Icons.search,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. App bar fixe
            _BookerAppBar(
              userName: userName,
              avatarUrl: profile?.profilePhotoUrl,
              onNotificationsTap: () =>
                  context.push(RouteNames.notifications),
              onLogoutTap: () async {
                await ref.read(authControllerProvider.notifier).signOut();
                if (!context.mounted) return;
                context.go(RouteNames.login);
              },
            ),

            // 2. Contenu scrollable avec pull-to-refresh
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: AppDimensions.gap16),
                        BmSearchBar(
                          readOnly: true,
                          onTap: () => context.push(RouteNames.searchResults),
                        ),
                        const SizedBox(height: AppDimensions.gap20),

                        BmSectionHeader(title: l10n.categories),
                        BookerCategoriesRow(
                          onSectorTap: (sector) {
                            ref.read(searchProvider.notifier).updateSector(sector);
                            context.push(RouteNames.searchResults);
                          },
                        ),
                        const SizedBox(height: AppDimensions.gap24),

                        // TODO V2 : section A proximite (necessite latitude/longitude
                        // renseignes lors de la creation de session)
                        // BmSectionHeader(title: l10n.nearbySection),
                        // const BookerNearbySection(),
                        // const SizedBox(height: AppDimensions.gap24),

                        BmSectionHeader(title: l10n.featuredSection),
                        const BookerFeaturedSection(),
                        const SizedBox(height: AppDimensions.gap24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// App bar fixe pleine largeur — tag BOOKME + avatar + greeting + actions
class _BookerAppBar extends StatelessWidget {
  const _BookerAppBar({
    required this.userName,
    this.avatarUrl,
    required this.onNotificationsTap,
    required this.onLogoutTap,
  });

  final String userName;
  final String? avatarUrl;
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
                initials: _initials(userName),
                imageUrl: avatarUrl,
              ),
              const SizedBox(width: AppDimensions.gap12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l10n.welcomeBooker,
                        style: AppTextStyles.greetingSub(context)),
                    Text(
                      userName.isEmpty ? '…' : userName,
                      style: AppTextStyles.greetingName(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.gap8),
              BmBadge(variant: BmBadgeVariant.blue, label: l10n.roleBooker),
              const SizedBox(width: AppDimensions.topBarIconGap),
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

  static String _initials(String name) {
    if (name.isEmpty) return '?';
    final parts = name.split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }
}
