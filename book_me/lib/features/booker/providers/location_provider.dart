import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';

/// Position GPS de l'utilisateur courant
final userLocationProvider =
    FutureProvider<({double latitude, double longitude})?>(
  (ref) async {
    final locationService = ref.watch(locationServiceProvider);
    return locationService.getCurrentPosition();
  },
);
