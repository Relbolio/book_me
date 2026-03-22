import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/constants/app_constants.dart';
import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/session.dart';

/// Sessions en vedette (mieux notees / plus recentes)
final featuredSessionsProvider = StreamProvider.autoDispose<List<Session>>((ref) {
  return ref
      .watch(sessionFirestoreServiceProvider)
      .watchFeaturedSessions(limit: AppConstants.featuredSessionsMax);
});
