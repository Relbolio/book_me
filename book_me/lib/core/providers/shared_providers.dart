import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/auth/auth_service.dart';
import '../../services/firestore/user_firestore_service.dart';
import '../../services/firestore/session_firestore_service.dart';
import '../../services/firestore/reservation_firestore_service.dart';
import '../../services/firestore/payment_firestore_service.dart';
import '../../services/firestore/review_firestore_service.dart';
import '../../services/firestore/favorite_firestore_service.dart';
import '../../services/firestore/notification_firestore_service.dart';
import '../../services/location/location_service.dart';
import '../../services/storage/storage_service.dart';
import 'firebase_providers.dart';

// ── Services Firestore ──

final userFirestoreServiceProvider = Provider<UserFirestoreService>(
  (ref) => UserFirestoreService(firestore: ref.watch(firestoreProvider)),
);

final sessionFirestoreServiceProvider = Provider<SessionFirestoreService>(
  (ref) => SessionFirestoreService(firestore: ref.watch(firestoreProvider)),
);

final reservationFirestoreServiceProvider = Provider<ReservationFirestoreService>(
  (ref) => ReservationFirestoreService(firestore: ref.watch(firestoreProvider)),
);

final paymentFirestoreServiceProvider = Provider<PaymentFirestoreService>(
  (ref) => PaymentFirestoreService(firestore: ref.watch(firestoreProvider)),
);

final reviewFirestoreServiceProvider = Provider<ReviewFirestoreService>(
  (ref) => ReviewFirestoreService(firestore: ref.watch(firestoreProvider)),
);

final favoriteFirestoreServiceProvider = Provider<FavoriteFirestoreService>(
  (ref) => FavoriteFirestoreService(firestore: ref.watch(firestoreProvider)),
);

final notificationFirestoreServiceProvider = Provider<NotificationFirestoreService>(
  (ref) => NotificationFirestoreService(firestore: ref.watch(firestoreProvider)),
);

// ── Location ──

final locationServiceProvider = Provider<LocationService>(
  (ref) => const LocationService(),
);

// ── Autres services ──

final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(auth: ref.watch(firebaseAuthProvider)),
);

final storageServiceProvider = Provider<StorageService>(
  (ref) => StorageService(storage: ref.watch(firebaseStorageProvider)),
);
