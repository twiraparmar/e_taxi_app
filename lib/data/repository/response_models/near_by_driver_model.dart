import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/near_by_driver_model.freezed.dart';

part '../../../gen/data/repository/response_models/near_by_driver_model.g.dart';

@freezed
class NearByDriver with _$NearByDriver {
  const factory NearByDriver({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'firebase_uid') required String firebaseUid,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    @JsonKey(name: 'profile_photo') required String? profilePhoto,
    @JsonKey(name: 'vehicle_type') required String vehicleType,
    @JsonKey(name: 'vehicle_brand') required String vehicleBrand,
    @JsonKey(name: 'vehicle_number') required String vehicleNumber,
    @JsonKey(name: 'rating') required double rating,
  }) = _NearByDriver;

  factory NearByDriver.fromJson(Map<String, dynamic> json) => _$NearByDriverFromJson(json);
}
