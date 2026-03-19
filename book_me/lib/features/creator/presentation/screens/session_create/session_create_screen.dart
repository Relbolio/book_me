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

  /// Cle pour forcer la reconstruction de l'IndexedStack apres restauration
  int _stackKey = 0;

  @override
  void initState() {
    super.initState();
    // Verifier s'il existe un brouillon sauvegarde
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkForDraft());
  }

  Future<void> _checkForDraft() async {
    final hasDraft = await SessionDraftController.hasSavedDraft();
    if (!hasDraft || !mounted) return;

    final shouldRestore = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(context.l10n.draftRestoreTitle),
        content: Text(context.l10n.draftRestoreDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.draftRestoreIgnore),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              context.l10n.draftRestoreRestore,
              style: const TextStyle(color: AppColors.blue),
            ),
          ),
        ],
      ),
    );

    if (!mounted) return;

    if (shouldRestore == true) {
      await ref.read(sessionDraftProvider.notifier).loadDraft();
      // Forcer la re-creation des widgets (TextEditingControllers dans initState)
      setState(() => _stackKey++);
    } else {
      // Ignorer = effacer le brouillon et repartir de zero
      await ref.read(sessionDraftProvider.notifier).clearDraft();
      ref.read(sessionDraftProvider.notifier).reset();
    }
  }

  /// Sauvegarde le draft et montre un dialog de confirmation avant de quitter
  Future<bool> _onWillPop() async {
    final draft = ref.read(sessionDraftProvider);
    final hasData = draft.sessionName.isNotEmpty ||
        draft.services.isNotEmpty ||
        draft.weeklySchedules.isNotEmpty;

    if (!hasData) return true; // rien a sauvegarder

    // Sauvegarder automatiquement le brouillon
    await ref.read(sessionDraftProvider.notifier).saveDraft();

    if (!mounted) return true;

    final shouldQuit = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(context.l10n.draftExitTitle),
        content: Text(context.l10n.draftExitDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.draftExitContinue),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              context.l10n.draftExitQuit,
              style: const TextStyle(color: AppColors.red),
            ),
          ),
        ],
      ),
    );

    return shouldQuit ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(sessionDraftProvider);
    final draftController = ref.read(sessionDraftProvider.notifier);
    final colors = AppColors.of(context);
    final step = draft.currentStep;

    final stepLabels = [
      context.l10n.stepInfos,
      context.l10n.stepServices,
      context.l10n.stepSchedule,
      context.l10n.stepConfig,
      context.l10n.stepSummary,
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final canLeave = await _onWillPop();
        if (canLeave && mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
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
                currentStep: step + 1,
                labels: stepLabels,
              ),
            ),
            Expanded(
              child: IndexedStack(
                key: ValueKey(_stackKey),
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
        onPressed: () async {
          final canLeave = await _onWillPop();
          if (canLeave && mounted) {
            Navigator.of(context).pop();
          }
        },
      ),
      title: Text(
        context.l10n.sessionCreateTitle,
        style: AppTextStyles.h3(context),
      ),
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

  /// Valide l'etape courante, sauvegarde le draft, puis avance
  void _onNext(int currentStep, SessionDraftController controller) {
    final draft = ref.read(sessionDraftProvider);
    final validation = validateStep(currentStep, draft);

    if (validation.isValid) {
      controller.goToStep(currentStep + 1);
      // Sauvegarde auto du brouillon a chaque changement d'etape
      unawaited(controller.saveDraft());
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
