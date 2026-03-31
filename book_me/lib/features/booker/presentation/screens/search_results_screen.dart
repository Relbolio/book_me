import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/constants/app_constants.dart';
import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/inputs/bm_search_bar.dart';
import '../../../../shared/widgets/layout/bm_bottom_tab_bar.dart';
import '../../../../shared/widgets/layout/bm_content_constraint.dart';
import '../../../../shared/widgets/layout/bm_section_header.dart';
import '../../providers/booker_tab_navigation.dart';
import '../../providers/search_provider.dart';
import '../helpers/sector_display_helper.dart';
import '../widgets/search_active_filters.dart';
import '../widgets/search_filter_panel.dart';
import '../widgets/search_results_list.dart';

/// Ecran #17 — Resultats de Recherche avec filtres et scroll infini.
class SearchResultsScreen extends ConsumerStatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  ConsumerState<SearchResultsScreen> createState() =>
      _SearchResultsScreenState();
}

class _SearchResultsScreenState extends ConsumerState<SearchResultsScreen> {
  late final ScrollController _scrollController;
  late final TextEditingController _searchController;
  Timer? _debounce;
  bool _filtersExpanded = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _searchController = TextEditingController(
      text: ref.read(searchProvider).query,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(paginatedSearchProvider.notifier).search();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.pixels > pos.maxScrollExtent - 200) {
      ref.read(paginatedSearchProvider.notifier).loadMore();
    }
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      Duration(milliseconds: AppConstants.searchDebounceMs),
      () {
        ref.read(searchProvider.notifier).updateQuery(value);
        _triggerSearch();
      },
    );
  }

  void _triggerSearch() {
    ref.read(paginatedSearchProvider.notifier).search();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = AppColors.of(context);
    final searchState = ref.watch(searchProvider);

    final title = searchState.sector != null
        ? SectorDisplayHelper.sectorName(searchState.sector!, l10n)
        : l10n.searchResults;

    final tabs = [
      BmTabItem(icon: Icons.home_outlined, label: l10n.tabHome),
      BmTabItem(icon: Icons.calendar_today_outlined, label: l10n.tabReservations),
      BmTabItem(icon: Icons.favorite_border, label: l10n.tabFavorites),
      BmTabItem(icon: Icons.person_outline, label: l10n.tabProfile),
    ];

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: colors.textPrimary,
            size: AppDimensions.iconMd,
          ),
          onPressed: () {
            ref.read(searchProvider.notifier).clear();
            context.go(RouteNames.bookerHome);
          },
        ),
        title: Text(title, style: AppTextStyles.h3(context)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: colors.glassBorder),
        ),
      ),
      bottomNavigationBar: BmBottomTabBar(
        tabs: tabs,
        currentIndex: BookerTabNavigation.currentIndex(context),
        onTap: (i) => BookerTabNavigation.onTabTap(context, i),
        onFabTap: () => BookerTabNavigation.onFabTap(context),
        fabIcon: Icons.search,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: BmContentConstraint(
          wide: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppDimensions.gap16),
              BmSearchBar(
                autofocus: true,
                controller: _searchController,
                onChanged: _onQueryChanged,
              ),
              const SizedBox(height: AppDimensions.gap12),
              SearchActiveFilters(onChanged: _triggerSearch),
              TextButton.icon(
                onPressed: () =>
                    setState(() => _filtersExpanded = !_filtersExpanded),
                icon: Icon(Icons.tune, size: 16, color: AppColors.blue),
                label: Text(
                  l10n.filters,
                  style: AppTextStyles.label(context)
                      .copyWith(color: AppColors.blue),
                ),
              ),
              AnimatedCrossFade(
                firstChild: const SizedBox.shrink(),
                secondChild: SearchFilterPanel(onSearch: _triggerSearch),
                crossFadeState: _filtersExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 200),
              ),
              const SizedBox(height: AppDimensions.gap12),
              BmSectionHeader(title: l10n.searchResults),
              SearchResultsList(scrollController: _scrollController),
            ],
          ),
        ),
      ),
    );
  }
}
