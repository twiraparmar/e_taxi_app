import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/location_model.freezed.dart';

part '../../../gen/data/repository/response_models/location_model.g.dart';

@freezed
class Location with _$Location {
  const factory Location({
    required double latitude,
    required double longitude,
  }) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);
}
