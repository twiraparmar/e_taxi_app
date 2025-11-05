// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/near_by_driver_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NearByDriverImpl _$$NearByDriverImplFromJson(Map<String, dynamic> json) =>
    _$NearByDriverImpl(
      id: (json['id'] as num).toInt(),
      firebaseUid: json['firebase_uid'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      profilePhoto: json['profile_photo'] as String?,
      vehicleType: json['vehicle_type'] as String,
      vehicleBrand: json['vehicle_brand'] as String,
      vehicleNumber: json['vehicle_number'] as String,
      rating: (json['rating'] as num).toDouble(),
    );

Map<String, dynamic> _$$NearByDriverImplToJson(_$NearByDriverImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firebase_uid': instance.firebaseUid,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile_photo': instance.profilePhoto,
      'vehicle_type': instance.vehicleType,
      'vehicle_brand': instance.vehicleBrand,
      'vehicle_number': instance.vehicleNumber,
      'rating': instance.rating,
    };
