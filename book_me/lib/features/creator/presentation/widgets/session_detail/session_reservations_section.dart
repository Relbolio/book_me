import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../shared/widgets/cards/bm_reservation_item.dart';
import '../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../providers/creator_sessions_provider.dart';

/// Section des dernières réservations d'une session (limite 5).
class SessionReservationsSection extends ConsumerWidget {
  const SessionReservationsSection({super.key, required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final reservationsAsync = ref.watch(sessionReservationsProvider(sessionId));
    final locale = Localizations.localeOf(context).languageCode;
    final timeFormatter = DateFormat('HH:mm', locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: l10n.lastReservationsSection),
        reservationsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => Text(
            l10n.error,
            style: AppTextStyles.bodySm(context),
          ),
          data: (reservations) {
            if (reservations.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  l10n.noReservationsYet,
                  style: AppTextStyles.bodySm(context),
                ),
              );
            }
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
          },
        ),
      ],
    );
  }
}
