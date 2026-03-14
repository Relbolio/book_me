import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../Datamodel/models/platform_config.freezed.dart';
part '../../../../Datamodel/models/platform_config.g.dart';

@freezed
class PlatformConfig with _$PlatformConfig {
  const factory PlatformConfig({
    required String key, // PK
    required String value,
    String? description,
  }) = _PlatformConfig;

  factory PlatformConfig.fromJson(Map<String, dynamic> json) =>
      _$PlatformConfigFromJson(json);
}
