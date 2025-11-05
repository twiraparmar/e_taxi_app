import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/geo_address_model.freezed.dart';

part '../../../gen/data/repository/response_models/geo_address_model.g.dart';

@freezed
class GeoAddress with _$GeoAddress {
  const factory GeoAddress({
    required double latitude,
    required double longitude,
    required String address,
  }) = _GeoAddress;

  factory GeoAddress.fromJson(Map<String, dynamic> json) =>
      _$GeoAddressFromJson(json);
}
