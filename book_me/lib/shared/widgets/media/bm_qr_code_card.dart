import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';

/// Carte QR Code — conteneur blanc 140×140 avec QrImageView (qr_flutter).
/// Enveloppé dans un RepaintBoundary pour capture screenshot via repaintKey.
/// Utilisation : BmQrCodeCard(url: 'https://bookme.app/session/abc')
class BmQrCodeCard extends StatelessWidget {
  // Pas de const car GlobalKey ne peut pas être const
  BmQrCodeCard({
    super.key,
    required this.url,
    this.repaintKey,
  });

  final String url;

  /// Clé de repaint pour capture d'image (screenshot) via RenderRepaintBoundary.
  final GlobalKey? repaintKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          context.l10n.qrCodeLabel,
          style: AppTextStyles.label(context),
        ),
        const SizedBox(height: AppDimensions.gap8),
        RepaintBoundary(
          key: repaintKey,
          child: Container(
            width: 140,
            height: 140,
            // Blanc forcé — doit rester blanc en dark mode pour la lisibilité du QR
            color: const Color(0xFFFFFFFF),
            padding: const EdgeInsets.all(AppDimensions.gap8),
            child: QrImageView(
              data: url,
              version: QrVersions.auto,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: Color(0xFF000000),
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: Color(0xFF000000),
              ),
              embeddedImage:
                  const AssetImage('assets/images/logo_bookme.png'),
              embeddedImageStyle: const QrEmbeddedImageStyle(
                size: Size(28, 28),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
