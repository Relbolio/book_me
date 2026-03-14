import 'package:firebase_messaging/firebase_messaging.dart';

/// Service de notifications push (FCM)
class PushNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// Initialise FCM et demande les permissions
  Future<void> initialize() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // TODO: Configurer les handlers de notification
    }
  }

  /// Recupere le token FCM pour l'enregistrer dans Firestore
  Future<String?> getToken() async {
    return _messaging.getToken();
  }

  /// Ecoute les changements de token
  Stream<String> onTokenRefresh() {
    return _messaging.onTokenRefresh;
  }

  /// Configure le handler pour les notifications en foreground
  void onForegroundMessage(void Function(RemoteMessage message) handler) {
    FirebaseMessaging.onMessage.listen(handler);
  }

  /// Configure le handler pour les notifications cliquees (app en background)
  void onMessageOpenedApp(void Function(RemoteMessage message) handler) {
    FirebaseMessaging.onMessageOpenedApp.listen(handler);
  }
}
