import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/driver_availability_model.freezed.dart';

part '../../../gen/data/repository/response_models/driver_availability_model.g.dart';

@freezed
class DriverAvailability with _$DriverAvailability {
  const factory DriverAvailability({
    @JsonKey(name: 'is_available') required bool isAvailable,
  }) = _DriverAvailability;

  factory DriverAvailability.fromJson(Map<String, dynamic> json) =>
      _$DriverAvailabilityFromJson(json);
}
