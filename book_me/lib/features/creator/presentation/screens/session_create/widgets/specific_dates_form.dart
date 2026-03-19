import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../shared/widgets/calendar/bm_calendar.dart';
import '../../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../providers/session_draft_provider.dart';

/// Formulaire dates spécifiques — sélection multi-dates via BmCalendar.
/// Utilisé pour ScheduleType.specificDates (Tourisme).
class SpecificDatesForm extends ConsumerStatefulWidget {
  const SpecificDatesForm({super.key});

  @override
  ConsumerState<SpecificDatesForm> createState() => _SpecificDatesFormState();
}

class _SpecificDatesFormState extends ConsumerState<SpecificDatesForm> {
  DateTime _focusedMonth = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(sessionDraftProvider);
    final controller = ref.read(sessionDraftProvider.notifier);
    final locale = Localizations.localeOf(context).toString();
    final selectedDates = draft.specificDates;

    // La date "sélectionnée" dans BmCalendar est mono — on la détourne
    // en passant selectedDate=null et gérant la sélection multiple en couleur
    // via availableDates (les dates déjà choisies seront toujours "disponibles").
    // On passe onDateSelected pour toggler la date dans la liste.

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.scheduleSpecificDates),
        BmCalendar(
          focusedMonth: _focusedMonth,
          // On n'utilise pas selectedDate ici (mode multi-select manuel)
          availableDates: null, // tous les jours futurs sont disponibles
          onDateSelected: (date) => _toggleDate(controller, draft, date),
          onMonthChanged: (m) => setState(() => _focusedMonth = m),
        ),
        if (selectedDates.isNotEmpty) ...[
          const SizedBox(height: AppDimensions.gap16),
          _SelectedDatesList(
            dates: selectedDates,
            locale: locale,
            onRemove: (date) => _toggleDate(controller, draft, date),
          ),
        ],
      ],
    );
  }

  void _toggleDate(
    SessionDraftController controller,
    SessionDraftState draft,
    DateTime date,
  ) {
    final normalized = DateTime(date.year, date.month, date.day);
    final current = List<DateTime>.from(draft.specificDates);
    final existingIndex = current.indexWhere(
      (d) => d.year == normalized.year &&
          d.month == normalized.month &&
          d.day == normalized.day,
    );
    if (existingIndex >= 0) {
      current.removeAt(existingIndex);
    } else {
      current.add(normalized);
      current.sort();
    }
    controller.updateSpecificDates(current);
  }
}

class _SelectedDatesList extends StatelessWidget {
  const _SelectedDatesList({
    required this.dates,
    required this.locale,
    required this.onRemove,
  });

  final List<DateTime> dates;
  final String locale;
  final ValueChanged<DateTime> onRemove;

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat.MMMd(locale);
    final colors = AppColors.of(context);

    return Wrap(
      spacing: AppDimensions.gap8,
      runSpacing: AppDimensions.gap8,
      children: dates.map((d) {
        return Container(
          padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
          decoration: BoxDecoration(
            color: colors.blueDim,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            border: Border.all(color: AppColors.blue),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                fmt.format(d),
                style: AppTextStyles.label(context)
                    .copyWith(color: AppColors.blue),
              ),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: () => onRemove(d),
                child: const Icon(Icons.close, color: AppColors.blue, size: 14),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
