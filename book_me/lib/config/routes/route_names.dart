/// Constantes de noms de routes pour GoRouter
class RouteNames {
  RouteNames._();

  // Auth
  static const splash = '/auth/splash';
  static const onboarding = '/auth/onboarding';
  static const login = '/auth/login';
  static const register = '/auth/register';
  static const roleSelection = '/auth/role-selection';
  static const forgotPassword = '/auth/forgot-password';
  static const emailVerification = '/auth/email-verification';

  // Creator
  static const creatorHome = '/creator';
  static const creatorProfile = '/creator/profile';
  static const sessionsList = '/creator/sessions';
  static const sessionCreate = '/creator/session/create';
  static const sessionPublished = '/creator/session/published';
  static const sessionDetail = '/creator/session'; // + /:id
  static const reservationsList = '/creator/reservations';
  static const reservationDetail = '/creator/reservation'; // + /:id
  static const dashboard = '/creator/dashboard';
  static const payout = '/creator/payout';

  // Booker
  static const bookerHome = '/booker';
  static const searchResults = '/booker/search';
  static const sessionPage = '/booker/session'; // + /:id
  static const selectService = '/booker/book/service'; // + /:sessionId
  static const bookingForm = '/booker/book/form';
  static const payment = '/booker/book/payment';
  static const confirmation = '/booker/book/confirmation'; // + /:reservationId
  static const myReservations = '/booker/reservations';
  static const favorites = '/booker/favorites';
  static const review = '/booker/review'; // + /:reservationId
  static const bookerProfile = '/booker/profile';

  // Deep linking
  static const deepLink = '/s'; // + /:sessionId
  static const roleUpgrade = '/deep-link/upgrade'; // + /:sessionId

  // Notifications
  static const notifications = '/notifications';
}
