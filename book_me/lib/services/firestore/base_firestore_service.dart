import 'package:cloud_firestore/cloud_firestore.dart';

/// Service Firestore generique avec operations CRUD de base.
///
/// Chaque service specifique herite de cette classe et fournit
/// le [collectionRef] type via `withConverter`.
abstract class BaseFirestoreService<T> {
  final FirebaseFirestore firestore;

  BaseFirestoreService({required this.firestore});

  /// Reference de la collection typee (avec withConverter)
  CollectionReference<T> get collectionRef;

  /// Recupere un document par ID
  Future<T?> getById(String id) async {
    final doc = await collectionRef.doc(id).get();
    return doc.data();
  }

  /// Recupere tous les documents, avec query builder optionnel
  Future<List<T>> getAll({
    Query<T> Function(Query<T> query)? queryBuilder,
  }) async {
    Query<T> query = collectionRef;
    if (queryBuilder != null) query = queryBuilder(query);
    final snapshot = await query.get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  /// Stream temps reel sur tous les documents
  Stream<List<T>> watchAll({
    Query<T> Function(Query<T> query)? queryBuilder,
  }) {
    Query<T> query = collectionRef;
    if (queryBuilder != null) query = queryBuilder(query);
    return query.snapshots().map(
      (snapshot) => snapshot.docs.map((doc) => doc.data()).toList(),
    );
  }

  /// Stream temps reel sur un document par ID
  Stream<T?> watchById(String id) {
    return collectionRef.doc(id).snapshots().map((doc) => doc.data());
  }

  /// Cree un document avec un ID specifique
  Future<void> create(String id, T data) async {
    await collectionRef.doc(id).set(data);
  }

  /// Met a jour des champs specifiques d'un document
  Future<void> update(String id, Map<String, dynamic> data) async {
    await firestore
        .collection(collectionRef.path)
        .doc(id)
        .update(data);
  }

  /// Supprime un document par ID
  Future<void> delete(String id) async {
    await collectionRef.doc(id).delete();
  }
}
