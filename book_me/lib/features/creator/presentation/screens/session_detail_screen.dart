import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/sector_config/sector_config_registry.dart';
import '../../../../shared/widgets/layout/bm_content_constraint.dart';
import '../../providers/creator_sessions_provider.dart';
import '../widgets/session_detail/session_header_card.dart';
import '../widgets/session_detail/session_reservations_section.dart';
import '../widgets/session_detail/session_services_section.dart';
import '../widgets/session_detail/session_share_section.dart';

/// Ecran #3 créateur — Détail d'une session avec partage.
class SessionDetailScreen extends ConsumerWidget {
  const SessionDetailScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final sessionAsync = ref.watch(sessionDetailProvider(sessionId));
    final servicesAsync = ref.watch(sessionServicesProvider(sessionId));

    return Scaffold(
      backgroundColor: AppColors.of(context).background,
      appBar: AppBar(
        backgroundColor: AppColors.of(context).background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.of(context).textPrimary,
              size: AppDimensions.iconMd),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go(RouteNames.creatorHome);
            }
          },
        ),
        title: Text(l10n.sessionDetailTitle, style: AppTextStyles.h3(context)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.of(context).glassBorder,
          ),
        ),
      ),
      body: sessionAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: Text(l10n.error, style: AppTextStyles.bodySm(context)),
        ),
        data: (session) {
          if (session == null) {
            return Center(
              child: Text(l10n.noData, style: AppTextStyles.bodySm(context)),
            );
          }
          final sectorConfig = SectorConfigRegistry.getConfig(session.sector);

          return BmContentConstraint(
            wide: true,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                top: AppDimensions.gap16,
                bottom: AppDimensions.gap24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SessionHeaderCard(
                    session: session,
                    sectorConfig: sectorConfig,
                  ),
                  const SizedBox(height: AppDimensions.sectionMarginTop),
                  servicesAsync.when(
                    loading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    error: (_, __) => const SizedBox.shrink(),
                    data: (services) => SessionServicesSection(
                      services: services,
                      sectorConfig: sectorConfig,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.sectionMarginTop),
                  SessionShareSection(session: session),
                  const SizedBox(height: AppDimensions.sectionMarginTop),
                  SessionReservationsSection(sessionId: sessionId),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
