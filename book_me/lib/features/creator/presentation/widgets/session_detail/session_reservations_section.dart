import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../shared/widgets/buttons/bm_outline_button.dart';
import '../../../../../shared/widgets/cards/bm_reservation_item.dart';
import '../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../providers/creator_sessions_provider.dart';

/// Section des dernieres reservations d'une session (limite 5).
class SessionReservationsSection extends ConsumerWidget {
  const SessionReservationsSection({super.key, required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final reservationsAsync = ref.watch(sessionReservationsProvider(sessionId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: l10n.lastReservationsSection),
        reservationsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, __) {
            debugPrint('[SessionReservationsSection] Error: $error');
            return _ErrorState(
              onRetry: () => ref.invalidate(
                sessionReservationsProvider(sessionId),
              ),
            );
          },
          data: (reservations) {
            if (reservations.isEmpty) return const _EmptyState();
            return _ReservationsList(reservations: reservations);
          },
        ),
      ],
    );
  }
}

/// Etat erreur — icone + message + bouton retry
class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.gap16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: 36, color: colors.textTertiary),
            const SizedBox(height: AppDimensions.gap8),
            Text(l10n.reservationsLoadError, style: AppTextStyles.secondary(context)),
            const SizedBox(height: AppDimensions.gap12),
            BmOutlineButton(label: l10n.reservationsRetry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}

/// Etat vide — icone + message
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.gap16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_note_outlined, size: 40, color: colors.textTertiary),
            const SizedBox(height: AppDimensions.gap12),
            Text(context.l10n.noReservationsYet, style: AppTextStyles.secondary(context)),
          ],
        ),
      ),
    );
  }
}

/// Liste des reservations
class _ReservationsList extends StatelessWidget {
  const _ReservationsList({required this.reservations});
  final List reservations;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final timeFormatter = DateFormat('HH:mm', locale);
    return Column(
      children: reservations.map((r) {
        final initials = r.reservantId.length >= 2
            ? r.reservantId.substring(0, 2).toUpperCase()
            : r.reservantId.toUpperCase();
        return BmReservationItem(
          initials: initials,
          name: r.reservantId,
          sessionInfo: r.reference,
          time: timeFormatter.format(r.createdAt),
        );
      }).toList(),
    );
  }
}
