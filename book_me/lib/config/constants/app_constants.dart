/// Constantes metier BookMe
class AppConstants {
  AppConstants._();

  // Commissions
  static const double bookingCommissionRate = 0.08; // 8%
  static const double payoutCommissionRate = 0.015; // 1.5%

  // Payout
  static const int minimumPayoutAmountFCFA = 5000;

  // Reservation
  static const String referencePrefix = 'BM';
  static const int paymentTimeoutMinutes = 5;

  // Avis
  static const int maxReviewCommentLength = 500;
  static const int minRating = 1;
  static const int maxRating = 5;

  // Profil
  static const int maxBusinessDescriptionLength = 300;
  static const int maxSessionNameLength = 100;
  static const int maxSessionDescriptionLength = 1000;
  static const int maxImageSizeMB = 5;

  // Capacite
  static const int maxCapacityPerSlot = 500;

  // Deep link — production
  static const String deepLinkBaseUrl = 'https://bookme.app/s/';

  // Deep link — dev via GitHub Pages
  static const String deepLinkDevBaseUrl = 'https://relbolio.github.io/book_me/s/';

  /// Custom URL scheme (test ADB uniquement)
  static const String deepLinkScheme = 'bookme';
  static const String deepLinkAdbUrl = 'bookme://open/s/';
}
