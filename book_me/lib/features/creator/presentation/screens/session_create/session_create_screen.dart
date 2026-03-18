import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../config/routes/route_names.dart';
import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../providers/creator_sessions_provider.dart';
import '../../../providers/session_draft_provider.dart';
import '../../../providers/session_draft_validation.dart';
import '../../../providers/validation_l10n_resolver.dart';
import '../../../../../shared/widgets/buttons/bm_ghost_button.dart';
import '../../../../../shared/widgets/buttons/bm_primary_button.dart';
import '../../../../../shared/widgets/layout/bm_step_indicator.dart';
import 'step_config_screen.dart';
import 'step_info_screen.dart';
import 'step_schedule_screen.dart';
import 'step_services_screen.dart';
import 'step_summary_screen.dart';

/// Ecran parent du flux multi-etapes de creation de session.
/// Orchestre les 5 etapes via IndexedStack et BmStepIndicator.
/// Navigation via sessionDraftProvider.currentStep (base 0).
class SessionCreateScreen extends ConsumerStatefulWidget {
  const SessionCreateScreen({super.key});

  @override
  ConsumerState<SessionCreateScreen> createState() =>
      _SessionCreateScreenState();
}

class _SessionCreateScreenState extends ConsumerState<SessionCreateScreen> {
  static const int _totalSteps = 5;
  static const int _lastStepIndex = _totalSteps - 1;

  bool _isPublishing = false;

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(sessionDraftProvider);
    final draftController = ref.read(sessionDraftProvider.notifier);
    final colors = AppColors.of(context);
    final step = draft.currentStep; // base 0

    final stepLabels = [
      context.l10n.stepInfos,
      context.l10n.stepServices,
      context.l10n.stepSchedule,
      context.l10n.stepConfig,
      context.l10n.stepSummary,
    ];

    return Scaffold(
      backgroundColor: colors.background,
      appBar: _buildAppBar(context, colors),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppDimensions.screenPadding,
              AppDimensions.gap16,
              AppDimensions.screenPadding,
              0,
            ),
            child: BmStepIndicator(
              totalSteps: _totalSteps,
              currentStep: step + 1, // BmStepIndicator attend base 1
              labels: stepLabels,
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: step,
              children: [
                const StepInfoScreen(),
                const StepServicesScreen(),
                const StepScheduleScreen(),
                const StepConfigScreen(),
                StepSummaryScreen(onGoToStep: _onGoToStep),
              ],
            ),
          ),
          _buildBottomBar(context, step, draftController, colors),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppColorsScheme colors,
  ) {
    return AppBar(
      backgroundColor: colors.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new_rounded,
            color: colors.textPrimary, size: AppDimensions.iconMd),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: Text(
        context.l10n.sessionCreateTitle,
        style: AppTextStyles.h3(context),
      ),
      centerTitle: true,
    );
  }

  Widget _buildBottomBar(
    BuildContext context,
    int step,
    SessionDraftController draftController,
    AppColorsScheme colors,
  ) {
    final isFirst = step == 0;
    final isLast = step == _lastStepIndex;
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;
    final allValid = ref.watch(allStepsValidProvider);

    return Container(
      color: colors.background,
      padding: EdgeInsets.fromLTRB(
        AppDimensions.screenPadding,
        AppDimensions.gap12,
        AppDimensions.screenPadding,
        AppDimensions.gap12 + bottomPadding,
      ),
      child: Row(
        children: [
          if (!isFirst) ...[
            Expanded(
              child: BmGhostButton(
                label: context.l10n.back,
                onPressed: _isPublishing
                    ? null
                    : () => draftController.goToStep(step - 1),
              ),
            ),
            const SizedBox(width: AppDimensions.itemGap),
          ],
          Expanded(
            flex: 2,
            child: BmPrimaryButton(
              label: isLast
                  ? context.l10n.summaryPublish
                  : context.l10n.next,
              isLoading: _isPublishing,
              onPressed: isLast
                  ? (allValid ? _onPublish : null)
                  : () => _onNext(step, draftController),
            ),
          ),
        ],
      ),
    );
  }

  /// Valide l'etape courante avant de passer a la suivante
  void _onNext(int currentStep, SessionDraftController controller) {
    final draft = ref.read(sessionDraftProvider);
    final validation = validateStep(currentStep, draft);

    if (validation.isValid) {
      controller.goToStep(currentStep + 1);
    } else if (validation.errorKey != null) {
      final message = resolveValidationKey(
        context.l10n,
        validation.errorKey!,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _onGoToStep(int step) {
    ref.read(sessionDraftProvider.notifier).goToStep(step);
  }

  Future<void> _onPublish() async {
    if (_isPublishing) return;
    setState(() => _isPublishing = true);

    final draft = ref.read(sessionDraftProvider);
    final sessionController =
        ref.read(sessionControllerProvider.notifier);
    final draftController = ref.read(sessionDraftProvider.notifier);

    try {
      final sessionId =
          await sessionController.createSessionComplete(draft);

      if (!mounted) return;

      if (sessionId != null) {
        // Effacer le brouillon local (memoire + SharedPreferences) apres publication
        draftController.reset();
        unawaited(draftController.clearDraft());
        if (!mounted) return;
        final sessionUrl = 'https://bookme.app/s/$sessionId';
        context.go(
          RouteNames.sessionPublished,
          extra: {'id': sessionId, 'url': sessionUrl},
        );
      } else {
        if (!mounted) return;
        context.showSnackBar(context.l10n.error, isError: true);
      }
    } catch (_) {
      if (mounted) {
        context.showSnackBar(context.l10n.error, isError: true);
      }
    } finally {
      if (mounted) setState(() => _isPublishing = false);
    }
  }
}
