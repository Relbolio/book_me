import 'package:share_plus/share_plus.dart';

import '../../config/constants/app_constants.dart';

/// Service de partage de liens et QR codes
class SharingService {
  /// Genere l'URL unique d'une session
  String getSessionUrl(String sessionId) =>
      '${AppConstants.deepLinkBaseUrl}$sessionId';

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
    // TODO: Ouvrir WhatsApp avec url_launcher
    // launchUrl(Uri.parse('https://wa.me/?text=$message'));
  }

  /// Partage via SMS
  Future<void> shareViaSMS({
    required String sessionId,
    required String sessionName,
    required String phoneNumber,
  }) async {
    final url = getSessionUrl(sessionId);
    // TODO: Ouvrir SMS avec url_launcher
    // launchUrl(Uri.parse('sms:$phoneNumber?body=...'));
  }
}
