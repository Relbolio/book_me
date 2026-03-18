import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/buttons/bm_ghost_button.dart';
import '../../../../shared/widgets/buttons/bm_primary_button.dart';
import '../../../../shared/widgets/feedback/bm_success_circle.dart';

/// Ecran de confirmation apres publication d'une session.
/// Affiche le cercle de succès, le lien copiable, un QR code placeholder
/// et des boutons de partage.
class SessionPublishedScreen extends ConsumerWidget {
  const SessionPublishedScreen({
    super.key,
    required this.sessionId,
    required this.sessionUrl,
  });

  final String sessionId;
  final String sessionUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.of(context);
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenPadding,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: AppDimensions.gap24),
                    const BmSuccessCircle(size: 88),
                    const SizedBox(height: AppDimensions.gap20),
                    Text(
                      context.l10n.publishedTitle,
                      style: AppTextStyles.h2(context),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.gap8),
                    Text(
                      context.l10n.publishedDesc,
                      style: AppTextStyles.bodySm(context),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.gap24),
                    _LinkCard(sessionUrl: sessionUrl),
                    const SizedBox(height: AppDimensions.cardGap),
                    _QrPlaceholder(),
                    const SizedBox(height: AppDimensions.gap24),
                    _ShareRow(sessionUrl: sessionUrl),
                    const SizedBox(height: AppDimensions.gap24),
                  ],
                ),
              ),
            ),
            _BottomCta(bottomPadding: bottomPadding),
          ],
        ),
      ),
    );
  }
}

// ── Lien copiable ────────────────────────────────────────────────────────────

class _LinkCard extends StatelessWidget {
  const _LinkCard({required this.sessionUrl});

  final String sessionUrl;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: sessionUrl));
        context.showSnackBar(context.l10n.copyLink);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.cardPadding,
          vertical: AppDimensions.gap12,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          border: Border.all(color: colors.glassBorder),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.publishedLink,
                    style: AppTextStyles.label(context),
                  ),
                  const SizedBox(height: AppDimensions.gap4),
                  Text(
                    sessionUrl,
                    style: AppTextStyles.bodySm(context).copyWith(
                      color: AppColors.blue,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.gap12),
            Icon(
              Icons.copy_rounded,
              size: AppDimensions.iconMd,
              color: AppColors.blue,
            ),
          ],
        ),
      ),
    );
  }
}

// ── QR Code placeholder ──────────────────────────────────────────────────────

class _QrPlaceholder extends StatelessWidget {
  const _QrPlaceholder();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.gap20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(color: colors.glassBorder),
      ),
      child: Column(
        children: [
          Icon(
            Icons.qr_code_2_rounded,
            size: 72,
            color: colors.textTertiary,
          ),
          const SizedBox(height: AppDimensions.gap8),
          Text(
            context.l10n.publishedQrCode,
            style: AppTextStyles.label(context),
          ),
        ],
      ),
    );
  }
}

// ── Boutons de partage ───────────────────────────────────────────────────────

class _ShareRow extends StatelessWidget {
  const _ShareRow({required this.sessionUrl});

  final String sessionUrl;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: BmGhostButton(
            label: context.l10n.copyLink,
            icon: const Icon(Icons.copy_rounded, size: AppDimensions.iconSm),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: sessionUrl));
              context.showSnackBar(context.l10n.copyLink);
            },
            isSmall: true,
          ),
        ),
        const SizedBox(width: AppDimensions.gap8),
        Expanded(
          child: BmGhostButton(
            label: 'WhatsApp',
            icon: const Icon(Icons.chat_rounded, size: AppDimensions.iconSm),
            onPressed: () {
              // Partage WhatsApp — délégué au SharingService
            },
            isSmall: true,
          ),
        ),
        const SizedBox(width: AppDimensions.gap8),
        Expanded(
          child: BmGhostButton(
            label: 'SMS',
            icon: const Icon(Icons.sms_rounded, size: AppDimensions.iconSm),
            onPressed: () {
              // Partage SMS — délégué au SharingService
            },
            isSmall: true,
          ),
        ),
      ],
    );
  }
}

// ── CTA bas de page ──────────────────────────────────────────────────────────

class _BottomCta extends StatelessWidget {
  const _BottomCta({required this.bottomPadding});

  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      color: colors.background,
      padding: EdgeInsets.fromLTRB(
        AppDimensions.screenPadding,
        AppDimensions.gap12,
        AppDimensions.screenPadding,
        AppDimensions.gap12 + bottomPadding,
      ),
      child: BmPrimaryButton(
        label: context.l10n.publishedViewSessions,
        onPressed: () => context.go(RouteNames.creatorHome),
      ),
    );
  }
}
