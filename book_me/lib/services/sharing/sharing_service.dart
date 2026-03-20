import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../config/constants/app_constants.dart';

/// Service de partage de liens et QR codes
class SharingService {
  /// Genere l'URL publique d'une session (production)
  String getSessionUrl(String sessionId) =>
      '${AppConstants.deepLinkBaseUrl}$sessionId';

  /// Genere l'URL deep link dev (custom scheme, fonctionne hors-ligne)
  /// Format: bookme:///s/{sessionId}
  String getSessionDevUrl(String sessionId) =>
      '${AppConstants.deepLinkDevBaseUrl}$sessionId';

  /// Partage un lien via le menu de partage natif
  Future<void> shareLink({
    required String sessionId,
    required String sessionName,
  }) async {
    final url = getSessionUrl(sessionId);
    await SharePlus.instance.share(
      ShareParams(
        text: 'Reservez "$sessionName" sur BookMe : $url',
      ),
    );
  }

  /// Partage via WhatsApp avec message pre-formate
  Future<void> shareViaWhatsApp({
    required String sessionId,
    required String sessionName,
  }) async {
    final url = getSessionUrl(sessionId);
    final message = Uri.encodeComponent(
      'Reservez "$sessionName" sur BookMe : $url',
    );
    final whatsappUri = Uri.parse('https://wa.me/?text=$message');
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      // Fallback vers le partage natif
      await shareLink(sessionId: sessionId, sessionName: sessionName);
    }
  }

  /// Partage via SMS avec lien pre-rempli
  Future<void> shareViaSMS({
    required String sessionId,
    required String sessionName,
  }) async {
    final url = getSessionUrl(sessionId);
    final body = Uri.encodeComponent(
      'Reservez "$sessionName" sur BookMe : $url',
    );
    final smsUri = Uri.parse('sms:?body=$body');
    if (await canLaunchUrl(smsUri)) {
      await launchUrl(smsUri);
    } else {
      await shareLink(sessionId: sessionId, sessionName: sessionName);
    }
  }

  /// Sauvegarde le QR code en PNG dans la galerie
  Future<bool> downloadQrCode(RenderRepaintBoundary boundary) async {
    try {
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return false;
      final pngBytes = byteData.buffer.asUint8List();
      await Gal.putImageBytes(pngBytes, name: 'bookme_qr_code');
      return true;
    } catch (_) {
      return false;
    }
  }
}
