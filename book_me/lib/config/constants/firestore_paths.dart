/// Chemins centralises vers les collections et sous-collections Firestore
class FirestorePaths {
  FirestorePaths._();

  // ── Collections principales ──
  static const users = 'users';
  static const sessions = 'sessions';
  static const reservations = 'reservations';
  static const payments = 'payments';
  static const payouts = 'payouts';
  static const reviews = 'reviews';
  static const favorites = 'favorites';
  static const notifications = 'notifications';
  static const platformConfig = 'platformConfig';

  // ── Sous-collections de Users ──
  static String creatorProfile(String userId) =>
      '$users/$userId/creatorProfile';

  // ── Sous-collections de Sessions ──
  static String services(String sessionId) =>
      '$sessions/$sessionId/services';

  static String weeklySchedules(String sessionId) =>
      '$sessions/$sessionId/weeklySchedules';

  static String unavailabilities(String sessionId) =>
      '$sessions/$sessionId/unavailabilities';

  static String timeSlots(String sessionId) =>
      '$sessions/$sessionId/timeSlots';

  // ── Sous-collections de Reservations ──
  static String reservationServices(String reservationId) =>
      '$reservations/$reservationId/services';

  static String sectorData(String reservationId) =>
      '$reservations/$reservationId/sectorData';
}
