import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../data/Datamodel/models/session.dart';
import '../../../../../services/sharing/sharing_service.dart';
import '../../../../../shared/widgets/buttons/bm_outline_button.dart';
import '../../../../../shared/widgets/buttons/bm_share_action_button.dart';
import '../../../../../shared/widgets/cards/bm_card.dart';
import '../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../../shared/widgets/media/bm_qr_code_card.dart';

/// Section partage d'une session — URL + QR code + boutons d'action.
class SessionShareSection extends StatefulWidget {
  const SessionShareSection({super.key, required this.session});

  final Session session;

  @override
  State<SessionShareSection> createState() => _SessionShareSectionState();
}

class _SessionShareSectionState extends State<SessionShareSection> {
  final _qrRepaintKey = GlobalKey();
  final _sharing = SharingService();

  String get _url =>
      widget.session.uniqueUrl ??
      _sharing.getSessionUrl(widget.session.id);

  Future<void> _copyLink() async {
    await Clipboard.setData(ClipboardData(text: _url));
    if (mounted) context.showSnackBar(context.l10n.linkCopied);
  }

  Future<void> _shareWhatsApp() async {
    await _sharing.shareViaWhatsApp(
      sessionId: widget.session.id,
      sessionName: widget.session.name,
    );
  }

  Future<void> _shareSMS() async {
    await _sharing.shareViaSMS(
      sessionId: widget.session.id,
      sessionName: widget.session.name,
    );
  }

  Future<void> _downloadQr() async {
    final boundary = _qrRepaintKey.currentContext?.findRenderObject()
        as RenderRepaintBoundary?;
    if (boundary == null) return;
    final success = await _sharing.downloadQrCode(boundary);
    if (!mounted) return;
    if (success) {
      context.showSnackBar(context.l10n.qrSaved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: l10n.shareSessionSection),
        BmCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── URL + bouton Copier ───────────────────
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _url,
                      style: AppTextStyles.bodySm(context).copyWith(
                        color: colors.textTertiary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.gap8),
                  BmOutlineButton(
                    label: l10n.copyLink,
                    onPressed: _copyLink,
                    isSmall: true,
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.gap16),

              // ── QR Code centré ────────────────────────
              Center(
                child: BmQrCodeCard(url: _url, repaintKey: _qrRepaintKey),
              ),
              const SizedBox(height: AppDimensions.gap16),

              // ── Boutons d'action ──────────────────────
              Row(
                children: [
                  Expanded(
                    child: BmShareActionButton(
                      icon: Icons.download_rounded,
                      label: l10n.downloadQr,
                      onPressed: _downloadQr,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.gap8),
                  Expanded(
                    child: BmShareActionButton(
                      icon: Icons.chat_rounded,
                      label: 'WhatsApp',
                      onPressed: _shareWhatsApp,
                      iconColor: AppColors.green,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.gap8),
                  Expanded(
                    child: BmShareActionButton(
                      icon: Icons.sms_rounded,
                      label: 'SMS',
                      onPressed: _shareSMS,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
