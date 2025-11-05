// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      firebaseUid: json['firebase_uid'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      signupWith: json['signup_with'] as String,
      email: json['email'] as String?,
      dob: json['dob'] as String?,
      phoneCountryCode: json['phone_country_code'] as String?,
      phone: json['phone'] as String?,
      profilePhoto: json['profile_photo'] as String?,
      isDriver: json['is_driver'] as bool,
      activeAsDriver: json['active_as_driver'] as bool,
      isBanned: json['is_banned'] as bool,
      vehicleType: json['vehicle_type'] as String?,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'firebase_uid': instance.firebaseUid,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'signup_with': instance.signupWith,
      'email': instance.email,
      'dob': instance.dob,
      'phone_country_code': instance.phoneCountryCode,
      'phone': instance.phone,
      'profile_photo': instance.profilePhoto,
      'is_driver': instance.isDriver,
      'active_as_driver': instance.activeAsDriver,
      'is_banned': instance.isBanned,
      'vehicle_type': instance.vehicleType,
    };
