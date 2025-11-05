import 'package:avees/utils/functions_utils.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/driver_model.freezed.dart';

part '../../../gen/data/repository/response_models/driver_model.g.dart';

@freezed
class Driver with _$Driver {
  // Added constructor. Must not have any parameter
  const Driver._();

  const factory Driver(
      {@JsonKey(name: 'license_number') required String? licenseNumber,
      @JsonKey(name: 'license_expiry_date') required String? licenseExpiryDate,
      @JsonKey(name: 'driving_license_front')
      required String? drivingLicenseFront,
      @JsonKey(name: 'driving_license_back')
      required String? drivingLicenseBack,
      @JsonKey(name: 'vehicle_type') required String? vehicleType,
      @JsonKey(name: 'vehicle_brand') required String? vehicleBrand,
      @JsonKey(name: 'vehicle_number') required String? vehicleNumber,
      @JsonKey(name: 'vehicle_manufacture_year')
      required int? vehicleManufactureYear,
      @JsonKey(name: 'vehicle_photo') required String? vehiclePhoto,
      @JsonKey(name: 'soat_photo') required String? soatPhoto,
      @JsonKey(name: 'is_verified') required bool isVerified}) = _Driver;

  factory Driver.fromJson(Map<String, dynamic> json) => _$DriverFromJson(json);

  bool hasValidLicenseInfo() {
    return !isNullOrEmpty(licenseNumber) &&
        !isNullOrEmpty(licenseExpiryDate) &&
        !isNullOrEmpty(drivingLicenseFront) &&
        !isNullOrEmpty(drivingLicenseBack);
  }

  bool hasValidVehicleInfo() {
    return !isNullOrEmpty(vehicleType) &&
        !isNullOrEmpty(vehicleBrand) &&
        !isNullOrEmpty(vehicleNumber) &&
        vehicleManufactureYear != null &&
        hasValidVehiclePhoto();
  }

  bool hasValidVehiclePhoto() {
    return isNullOrEmpty(vehiclePhoto);
  }
}
