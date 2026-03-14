import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/session.dart';
import '../../../data/Datamodel/enums/sector.dart';

/// Sessions publiques par secteur (exploration)
final publicSessionsBySectorProvider =
    StreamProvider.family<List<Session>, Sector>((ref, sector) {
  return ref.watch(sessionFirestoreServiceProvider).watchPublicBySector(sector);
});

// TODO: Ajouter des providers pour :
// - Sessions a proximite (GPS)
// - Sessions mises en avant (populaires/recentes)
