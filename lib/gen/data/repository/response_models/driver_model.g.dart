// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/driver_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DriverImpl _$$DriverImplFromJson(Map<String, dynamic> json) => _$DriverImpl(
      licenseNumber: json['license_number'] as String?,
      licenseExpiryDate: json['license_expiry_date'] as String?,
      drivingLicenseFront: json['driving_license_front'] as String?,
      drivingLicenseBack: json['driving_license_back'] as String?,
      vehicleType: json['vehicle_type'] as String?,
      vehicleBrand: json['vehicle_brand'] as String?,
      vehicleNumber: json['vehicle_number'] as String?,
      vehicleManufactureYear:
          (json['vehicle_manufacture_year'] as num?)?.toInt(),
      vehiclePhoto: json['vehicle_photo'] as String?,
      soatPhoto: json['soat_photo'] as String?,
      isVerified: json['is_verified'] as bool,
    );

Map<String, dynamic> _$$DriverImplToJson(_$DriverImpl instance) =>
    <String, dynamic>{
      'license_number': instance.licenseNumber,
      'license_expiry_date': instance.licenseExpiryDate,
      'driving_license_front': instance.drivingLicenseFront,
      'driving_license_back': instance.drivingLicenseBack,
      'vehicle_type': instance.vehicleType,
      'vehicle_brand': instance.vehicleBrand,
      'vehicle_number': instance.vehicleNumber,
      'vehicle_manufacture_year': instance.vehicleManufactureYear,
      'vehicle_photo': instance.vehiclePhoto,
      'soat_photo': instance.soatPhoto,
      'is_verified': instance.isVerified,
    };
