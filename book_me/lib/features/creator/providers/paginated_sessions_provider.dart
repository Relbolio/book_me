import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/session.dart';
import '../../auth/providers/auth_provider.dart';

const _pageSize = 15;

/// Etat de la pagination des sessions
class PaginatedSessionsState {
  final List<Session> sessions;
  final bool isLoadingMore;
  final bool hasMore;
  final DocumentSnapshot? lastDocument;
  final Object? error;

  const PaginatedSessionsState({
    this.sessions = const [],
    this.isLoadingMore = false,
    this.hasMore = true,
    this.lastDocument,
    this.error,
  });

  PaginatedSessionsState copyWith({
    List<Session>? sessions,
    bool? isLoadingMore,
    bool? hasMore,
    DocumentSnapshot? lastDocument,
    Object? error,
  }) {
    return PaginatedSessionsState(
      sessions: sessions ?? this.sessions,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      lastDocument: lastDocument ?? this.lastDocument,
      error: error,
    );
  }
}

/// Controller pour la pagination des sessions createur
class PaginatedSessionsController extends Notifier<PaginatedSessionsState> {
  @override
  PaginatedSessionsState build() {
    // Charger la premiere page automatiquement
    Future.microtask(() => loadFirstPage());
    return const PaginatedSessionsState();
  }

  Future<void> loadFirstPage() async {
    final userId = ref.read(currentFirebaseUserProvider)?.uid;
    if (userId == null) return;

    state = const PaginatedSessionsState();

    try {
      final service = ref.read(sessionFirestoreServiceProvider);
      final snapshot = await service.getByCreatorPaginatedRaw(
        creatorId: userId,
        limit: _pageSize,
      );

      if (snapshot == null || snapshot.docs.isEmpty) {
        state = state.copyWith(hasMore: false);
        return;
      }

      state = PaginatedSessionsState(
        sessions: snapshot.docs.map((d) => d.data()).toList(),
        hasMore: snapshot.docs.length >= _pageSize,
        lastDocument: snapshot.docs.last,
      );
    } catch (e) {
      state = state.copyWith(error: e, hasMore: false);
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoadingMore || !state.hasMore) return;

    final userId = ref.read(currentFirebaseUserProvider)?.uid;
    if (userId == null) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final service = ref.read(sessionFirestoreServiceProvider);
      final snapshot = await service.getByCreatorPaginatedRaw(
        creatorId: userId,
        limit: _pageSize,
        startAfter: state.lastDocument,
      );

      if (snapshot == null || snapshot.docs.isEmpty) {
        state = state.copyWith(isLoadingMore: false, hasMore: false);
        return;
      }

      final newSessions = snapshot.docs.map((d) => d.data()).toList();
      state = state.copyWith(
        sessions: [...state.sessions, ...newSessions],
        isLoadingMore: false,
        hasMore: newSessions.length >= _pageSize,
        lastDocument: snapshot.docs.last,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e);
    }
  }

  Future<void> refresh() async {
    await loadFirstPage();
  }
}

final paginatedSessionsProvider =
    NotifierProvider<PaginatedSessionsController, PaginatedSessionsState>(
  PaginatedSessionsController.new,
);
