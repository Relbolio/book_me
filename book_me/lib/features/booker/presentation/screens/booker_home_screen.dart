/// Écran #16 — Accueil Réservant (Exploration)
/// Barre de recherche, grille catégories, sections À proximité et En vedette.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/feedback/bm_badge.dart';
import '../../../../shared/widgets/inputs/bm_search_bar.dart';
import '../../../../shared/widgets/layout/bm_bottom_tab_bar.dart';
import '../../../../shared/widgets/layout/bm_content_constraint.dart';
import '../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../shared/widgets/layout/bm_top_bar.dart';
import '../../../../shared/widgets/buttons/bm_icon_button.dart';
import '../../../auth/providers/auth_provider.dart';
import '../../providers/booker_tab_navigation.dart';
import '../../providers/search_provider.dart';
import '../widgets/category_grid.dart';
import '../widgets/booker_nearby_section.dart';
import '../widgets/booker_featured_section.dart';

class BookerHomeScreen extends ConsumerWidget {
  const BookerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profileAsync = ref.watch(currentUserProfileProvider);
    final profile = profileAsync.value;
    final userName = profile != null
        ? '${profile.firstName} ${profile.lastName}'.trim()
        : '';

    final tabs = [
      BmTabItem(icon: Icons.home_outlined, label: l10n.tabHome),
      BmTabItem(icon: Icons.calendar_today_outlined, label: l10n.tabReservations),
      BmTabItem(icon: Icons.favorite_border, label: l10n.tabFavorites),
      BmTabItem(icon: Icons.person_outline, label: l10n.tabProfile),
    ];

    return Scaffold(
      bottomNavigationBar: BmBottomTabBar(
        tabs: tabs,
        currentIndex: BookerTabNavigation.currentIndex(context),
        onTap: (i) => BookerTabNavigation.onTabTap(context, i),
        onFabTap: () => BookerTabNavigation.onFabTap(context),
        fabIcon: Icons.search,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: BmContentConstraint(
            wide: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Top bar
                BmTopBar(
                  greeting: l10n.welcomeBooker,
                  name: userName,
                  actions: [
                    BmBadge(
                      variant: BmBadgeVariant.blue,
                      label: l10n.roleBooker,
                    ),
                    BmIconButton(
                      icon: const Icon(Icons.notifications_outlined, size: 20),
                      onPressed: () => context.push(RouteNames.notifications),
                    ),
                  ],
                ),

                // 2. Search bar
                BmSearchBar(
                  readOnly: true,
                  onTap: () => context.push(RouteNames.searchResults),
                ),
                const SizedBox(height: AppDimensions.gap20),

                // 3. Categories
                BmSectionHeader(title: l10n.categories),
                BookerCategoriesGrid(
                  onSectorTap: (sector) {
                    ref.read(searchProvider.notifier).updateSector(sector);
                    context.push(RouteNames.searchResults);
                  },
                ),
                const SizedBox(height: AppDimensions.gap24),

                // 4. Nearby
                BmSectionHeader(title: l10n.nearbySection),
                const BookerNearbySection(),
                const SizedBox(height: AppDimensions.gap24),

                // 5. Featured
                BmSectionHeader(title: l10n.featuredSection),
                const BookerFeaturedSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
