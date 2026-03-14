import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../Datamodel/models/favorite.freezed.dart';
part '../../../../Datamodel/models/favorite.g.dart';

@freezed
class Favorite with _$Favorite {
  const factory Favorite({
    required String id,
    required String reservantId,
    required String sessionId, // unique constraint on (reservantId, sessionId)
    required DateTime createdAt,
  }) = _Favorite;

  factory Favorite.fromJson(Map<String, dynamic> json) =>
      _$FavoriteFromJson(json);
}
