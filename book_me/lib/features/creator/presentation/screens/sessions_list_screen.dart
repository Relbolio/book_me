import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../providers/paginated_sessions_provider.dart';
import '../widgets/creator_session_card.dart';

/// Ecran liste complète des sessions créateur avec pagination infinie.
class SessionsListScreen extends ConsumerStatefulWidget {
  const SessionsListScreen({super.key});

  @override
  ConsumerState<SessionsListScreen> createState() => _SessionsListScreenState();
}

class _SessionsListScreenState extends ConsumerState<SessionsListScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 200) {
      ref.read(paginatedSessionsProvider.notifier).loadNextPage();
    }
  }

  Future<void> _onRefresh() async {
    await ref.read(paginatedSessionsProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;
    final state = ref.watch(paginatedSessionsProvider);

    final isFirstLoad = state.sessions.isEmpty && state.error == null && state.isLoadingMore == false;
    final hasError = state.error != null && state.sessions.isEmpty;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: _buildAppBar(context, colors, l10n),
      body: BmContentConstraint(
        wide: true,
        child: _buildBody(context, state, isFirstLoad, hasError, l10n, colors),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppColorsScheme colors,
    AppLocalizations l10n,
  ) {
    return AppBar(
      backgroundColor: colors.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new_rounded,
            color: colors.textPrimary, size: AppDimensions.iconMd),
        onPressed: () => context.pop(),
      ),
      title: Text(l10n.allSessions, style: AppTextStyles.h3(context)),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: colors.glassBorder,
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    PaginatedSessionsState state,
    bool isFirstLoad,
    bool hasError,
    AppLocalizations l10n,
    AppColorsScheme colors,
  ) {
    if (isFirstLoad) {
      return const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.blue,
          ),
        ),
      );
    }

    if (hasError) {
      return _ErrorState(
        onRetry: () => ref.read(paginatedSessionsProvider.notifier).refresh(),
      );
    }

    if (state.sessions.isEmpty) {
      return const _EmptyState();
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: AppColors.blue,
      backgroundColor: colors.surface,
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          AppDimensions.horizontalPadding(context),
          AppDimensions.gap16,
          AppDimensions.horizontalPadding(context),
          AppDimensions.gap24,
        ),
        itemCount: state.sessions.length + 1,
        itemBuilder: (context, index) {
          if (index == state.sessions.length) {
            return _ListFooter(
              isLoadingMore: state.isLoadingMore,
              hasMore: state.hasMore,
            );
          }
          final session = state.sessions[index];
          return CreatorSessionCard(
            session: session,
            onTap: () => context.push('${RouteNames.sessionDetail}/${session.id}'),
          );
        },
      ),
    );
  }
}

// ── Pied de liste (chargement / fin) ──────────────────────────────────────

class _ListFooter extends StatelessWidget {
  const _ListFooter({required this.isLoadingMore, required this.hasMore});

  final bool isLoadingMore;
  final bool hasMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppDimensions.gap24),
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.blue,
            ),
          ),
        ),
      );
    }

    if (!hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.gap20),
        child: Center(
          child: Text(l10n.noMoreSessions, style: AppTextStyles.bodyXs(context)),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

// ── Etat vide ─────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.event_note_outlined, size: 48, color: colors.textTertiary),
          const SizedBox(height: AppDimensions.gap12),
          Text(l10n.noSessionsYet, style: AppTextStyles.secondary(context)),
        ],
      ),
    );
  }
}

// ── Etat d'erreur ─────────────────────────────────────────────────────────

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: 48, color: colors.textTertiary),
            const SizedBox(height: AppDimensions.gap12),
            Text(l10n.sessionsLoadError, style: AppTextStyles.secondary(context)),
            const SizedBox(height: AppDimensions.gap16),
            BmOutlineButton(label: l10n.sessionsRetry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
