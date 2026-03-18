import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../config/constants/app_constants.dart';
import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../shared/widgets/inputs/bm_text_field.dart';
import '../../../../../creator/providers/session_draft_provider.dart';

/// Champ "Description" multilignes avec compteur de caracteres.
class SessionDescField extends ConsumerStatefulWidget {
  const SessionDescField({super.key});

  @override
  ConsumerState<SessionDescField> createState() => _SessionDescFieldState();
}

class _SessionDescFieldState extends ConsumerState<SessionDescField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final initial = ref.read(sessionDraftProvider).sessionDescription;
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
    final current = ref.watch(sessionDraftProvider).sessionDescription.length;
    final max = AppConstants.maxSessionDescriptionLength;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmTextField(
          controller: _controller,
          label: context.l10n.sessionDescLabel,
          hint: context.l10n.sessionDescHint,
          maxLines: 4,
          keyboardType: TextInputType.multiline,
          onChanged: (v) {
            if (v.length <= max) {
              ref
                  .read(sessionDraftProvider.notifier)
                  .updateSessionDescription(v);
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
