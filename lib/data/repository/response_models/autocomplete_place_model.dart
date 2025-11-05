import 'package:freezed_annotation/freezed_annotation.dart';

import 'location_model.dart';

part '../../../gen/data/repository/response_models/autocomplete_place_model.freezed.dart';

part '../../../gen/data/repository/response_models/autocomplete_place_model.g.dart';

@freezed
class AutocompletePlaceResponse with _$AutocompletePlaceResponse {
  const factory AutocompletePlaceResponse({
    required List<PlacePrediction> predictions,
  }) = _AutocompletePlaceResponse;

  factory AutocompletePlaceResponse.fromJson(Map<String, dynamic> json) =>
      _$AutocompletePlaceResponseFromJson(json);
}

@freezed
class PlacePrediction with _$PlacePrediction {
  const factory PlacePrediction({
    required String id,
    required String formattedAddress,
    required Location location,
    required DisplayName displayName,
    PlusCode? plusCode,
  }) = _PlacePrediction;

  factory PlacePrediction.fromJson(Map<String, dynamic> json) =>
      _$PlacePredictionFromJson(json);
}

@freezed
class DisplayName with _$DisplayName {
  const factory DisplayName({
    required String text,
    required String languageCode,
  }) = _DisplayName;

  factory DisplayName.fromJson(Map<String, dynamic> json) =>
      _$DisplayNameFromJson(json);
}

@freezed
class PlusCode with _$PlusCode {
  const factory PlusCode({
    required String globalCode,
    required String compoundCode,
  }) = _PlusCode;

  factory PlusCode.fromJson(Map<String, dynamic> json) =>
      _$PlusCodeFromJson(json);
}
