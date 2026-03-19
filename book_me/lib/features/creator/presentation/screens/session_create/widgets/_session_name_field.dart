import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../config/constants/app_constants.dart';
import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../shared/widgets/inputs/bm_text_field.dart';
import '../../../../../creator/providers/session_draft_provider.dart';

/// Champ "Nom de la session" avec compteur de caracteres.
class SessionNameField extends ConsumerStatefulWidget {
  const SessionNameField({super.key});

  @override
  ConsumerState<SessionNameField> createState() => _SessionNameFieldState();
}

class _SessionNameFieldState extends ConsumerState<SessionNameField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final initial = ref.read(sessionDraftProvider).sessionName;
    _controller = TextEditingController(text: initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final current = ref.watch(sessionDraftProvider).sessionName.length;
    final max = AppConstants.maxSessionNameLength;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmTextField(
          controller: _controller,
          label: context.l10n.sessionNameLabel,
          hint: context.l10n.sessionNameHint,
          maxLines: 1,
          onChanged: (v) {
            if (v.length <= max) {
              ref.read(sessionDraftProvider.notifier).updateSessionName(v);
            }
          },
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            context.l10n.charCounter(
              current.toString(),
              max.toString(),
            ),
            style: AppTextStyles.bodyXs(context).copyWith(
              color: current >= max ? AppColors.amber : colors.textTertiary,
            ),
          ),
        ),
      ],
    );
  }
}
