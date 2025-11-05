import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/user_model.freezed.dart';

part '../../../gen/data/repository/response_models/user_model.g.dart';

@freezed
class User with _$User {
  const factory User({
    @JsonKey(name: 'firebase_uid') required String firebaseUid,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    @JsonKey(name: 'signup_with') required String signupWith,
    required String? email,
    required String? dob,
    @JsonKey(name: 'phone_country_code') required String? phoneCountryCode,
    required String? phone,
    @JsonKey(name: 'profile_photo') required String? profilePhoto,
    @JsonKey(name: 'is_driver') required bool isDriver,
    @JsonKey(name: 'active_as_driver') required bool activeAsDriver,
    @JsonKey(name: 'is_banned') required bool isBanned,
    @JsonKey(name: 'vehicle_type') String? vehicleType,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
