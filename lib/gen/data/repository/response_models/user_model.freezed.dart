// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  @JsonKey(name: 'firebase_uid')
  String get firebaseUid => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'signup_with')
  String get signupWith => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get dob => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_country_code')
  String? get phoneCountryCode => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_photo')
  String? get profilePhoto => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_driver')
  bool get isDriver => throw _privateConstructorUsedError;
  @JsonKey(name: 'active_as_driver')
  bool get activeAsDriver => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_banned')
  bool get isBanned => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_type')
  String? get vehicleType => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {@JsonKey(name: 'firebase_uid') String firebaseUid,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(name: 'signup_with') String signupWith,
      String? email,
      String? dob,
      @JsonKey(name: 'phone_country_code') String? phoneCountryCode,
      String? phone,
      @JsonKey(name: 'profile_photo') String? profilePhoto,
      @JsonKey(name: 'is_driver') bool isDriver,
      @JsonKey(name: 'active_as_driver') bool activeAsDriver,
      @JsonKey(name: 'is_banned') bool isBanned,
      @JsonKey(name: 'vehicle_type') String? vehicleType});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firebaseUid = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? signupWith = null,
    Object? email = freezed,
    Object? dob = freezed,
    Object? phoneCountryCode = freezed,
    Object? phone = freezed,
    Object? profilePhoto = freezed,
    Object? isDriver = null,
    Object? activeAsDriver = null,
    Object? isBanned = null,
    Object? vehicleType = freezed,
  }) {
    return _then(_value.copyWith(
      firebaseUid: null == firebaseUid
          ? _value.firebaseUid
          : firebaseUid // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      signupWith: null == signupWith
          ? _value.signupWith
          : signupWith // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      dob: freezed == dob
          ? _value.dob
          : dob // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneCountryCode: freezed == phoneCountryCode
          ? _value.phoneCountryCode
          : phoneCountryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePhoto: freezed == profilePhoto
          ? _value.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      isDriver: null == isDriver
          ? _value.isDriver
          : isDriver // ignore: cast_nullable_to_non_nullable
              as bool,
      activeAsDriver: null == activeAsDriver
          ? _value.activeAsDriver
          : activeAsDriver // ignore: cast_nullable_to_non_nullable
              as bool,
      isBanned: null == isBanned
          ? _value.isBanned
          : isBanned // ignore: cast_nullable_to_non_nullable
              as bool,
      vehicleType: freezed == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'firebase_uid') String firebaseUid,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(name: 'signup_with') String signupWith,
      String? email,
      String? dob,
      @JsonKey(name: 'phone_country_code') String? phoneCountryCode,
      String? phone,
      @JsonKey(name: 'profile_photo') String? profilePhoto,
      @JsonKey(name: 'is_driver') bool isDriver,
      @JsonKey(name: 'active_as_driver') bool activeAsDriver,
      @JsonKey(name: 'is_banned') bool isBanned,
      @JsonKey(name: 'vehicle_type') String? vehicleType});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firebaseUid = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? signupWith = null,
    Object? email = freezed,
    Object? dob = freezed,
    Object? phoneCountryCode = freezed,
    Object? phone = freezed,
    Object? profilePhoto = freezed,
    Object? isDriver = null,
    Object? activeAsDriver = null,
    Object? isBanned = null,
    Object? vehicleType = freezed,
  }) {
    return _then(_$UserImpl(
      firebaseUid: null == firebaseUid
          ? _value.firebaseUid
          : firebaseUid // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      signupWith: null == signupWith
          ? _value.signupWith
          : signupWith // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      dob: freezed == dob
          ? _value.dob
          : dob // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneCountryCode: freezed == phoneCountryCode
          ? _value.phoneCountryCode
          : phoneCountryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePhoto: freezed == profilePhoto
          ? _value.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      isDriver: null == isDriver
          ? _value.isDriver
          : isDriver // ignore: cast_nullable_to_non_nullable
              as bool,
      activeAsDriver: null == activeAsDriver
          ? _value.activeAsDriver
          : activeAsDriver // ignore: cast_nullable_to_non_nullable
              as bool,
      isBanned: null == isBanned
          ? _value.isBanned
          : isBanned // ignore: cast_nullable_to_non_nullable
              as bool,
      vehicleType: freezed == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
      {@JsonKey(name: 'firebase_uid') required this.firebaseUid,
      @JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      @JsonKey(name: 'signup_with') required this.signupWith,
      required this.email,
      required this.dob,
      @JsonKey(name: 'phone_country_code') required this.phoneCountryCode,
      required this.phone,
      @JsonKey(name: 'profile_photo') required this.profilePhoto,
      @JsonKey(name: 'is_driver') required this.isDriver,
      @JsonKey(name: 'active_as_driver') required this.activeAsDriver,
      @JsonKey(name: 'is_banned') required this.isBanned,
      @JsonKey(name: 'vehicle_type') this.vehicleType});

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  @JsonKey(name: 'firebase_uid')
  final String firebaseUid;
  @override
  @JsonKey(name: 'first_name')
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  final String lastName;
  @override
  @JsonKey(name: 'signup_with')
  final String signupWith;
  @override
  final String? email;
  @override
  final String? dob;
  @override
  @JsonKey(name: 'phone_country_code')
  final String? phoneCountryCode;
  @override
  final String? phone;
  @override
  @JsonKey(name: 'profile_photo')
  final String? profilePhoto;
  @override
  @JsonKey(name: 'is_driver')
  final bool isDriver;
  @override
  @JsonKey(name: 'active_as_driver')
  final bool activeAsDriver;
  @override
  @JsonKey(name: 'is_banned')
  final bool isBanned;
  @override
  @JsonKey(name: 'vehicle_type')
  final String? vehicleType;

  @override
  String toString() {
    return 'User(firebaseUid: $firebaseUid, firstName: $firstName, lastName: $lastName, signupWith: $signupWith, email: $email, dob: $dob, phoneCountryCode: $phoneCountryCode, phone: $phone, profilePhoto: $profilePhoto, isDriver: $isDriver, activeAsDriver: $activeAsDriver, isBanned: $isBanned, vehicleType: $vehicleType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.firebaseUid, firebaseUid) ||
                other.firebaseUid == firebaseUid) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.signupWith, signupWith) ||
                other.signupWith == signupWith) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.dob, dob) || other.dob == dob) &&
            (identical(other.phoneCountryCode, phoneCountryCode) ||
                other.phoneCountryCode == phoneCountryCode) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.isDriver, isDriver) ||
                other.isDriver == isDriver) &&
            (identical(other.activeAsDriver, activeAsDriver) ||
                other.activeAsDriver == activeAsDriver) &&
            (identical(other.isBanned, isBanned) ||
                other.isBanned == isBanned) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      firebaseUid,
      firstName,
      lastName,
      signupWith,
      email,
      dob,
      phoneCountryCode,
      phone,
      profilePhoto,
      isDriver,
      activeAsDriver,
      isBanned,
      vehicleType);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {@JsonKey(name: 'firebase_uid') required final String firebaseUid,
      @JsonKey(name: 'first_name') required final String firstName,
      @JsonKey(name: 'last_name') required final String lastName,
      @JsonKey(name: 'signup_with') required final String signupWith,
      required final String? email,
      required final String? dob,
      @JsonKey(name: 'phone_country_code')
      required final String? phoneCountryCode,
      required final String? phone,
      @JsonKey(name: 'profile_photo') required final String? profilePhoto,
      @JsonKey(name: 'is_driver') required final bool isDriver,
      @JsonKey(name: 'active_as_driver') required final bool activeAsDriver,
      @JsonKey(name: 'is_banned') required final bool isBanned,
      @JsonKey(name: 'vehicle_type') final String? vehicleType}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  @JsonKey(name: 'firebase_uid')
  String get firebaseUid;
  @override
  @JsonKey(name: 'first_name')
  String get firstName;
  @override
  @JsonKey(name: 'last_name')
  String get lastName;
  @override
  @JsonKey(name: 'signup_with')
  String get signupWith;
  @override
  String? get email;
  @override
  String? get dob;
  @override
  @JsonKey(name: 'phone_country_code')
  String? get phoneCountryCode;
  @override
  String? get phone;
  @override
  @JsonKey(name: 'profile_photo')
  String? get profilePhoto;
  @override
  @JsonKey(name: 'is_driver')
  bool get isDriver;
  @override
  @JsonKey(name: 'active_as_driver')
  bool get activeAsDriver;
  @override
  @JsonKey(name: 'is_banned')
  bool get isBanned;
  @override
  @JsonKey(name: 'vehicle_type')
  String? get vehicleType;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
