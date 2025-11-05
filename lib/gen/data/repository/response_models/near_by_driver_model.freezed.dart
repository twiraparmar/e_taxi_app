// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/near_by_driver_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NearByDriver _$NearByDriverFromJson(Map<String, dynamic> json) {
  return _NearByDriver.fromJson(json);
}

/// @nodoc
mixin _$NearByDriver {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'firebase_uid')
  String get firebaseUid => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_photo')
  String? get profilePhoto => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_type')
  String get vehicleType => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_brand')
  String get vehicleBrand => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_number')
  String get vehicleNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'rating')
  double get rating => throw _privateConstructorUsedError;

  /// Serializes this NearByDriver to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NearByDriver
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NearByDriverCopyWith<NearByDriver> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NearByDriverCopyWith<$Res> {
  factory $NearByDriverCopyWith(
          NearByDriver value, $Res Function(NearByDriver) then) =
      _$NearByDriverCopyWithImpl<$Res, NearByDriver>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'firebase_uid') String firebaseUid,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(name: 'profile_photo') String? profilePhoto,
      @JsonKey(name: 'vehicle_type') String vehicleType,
      @JsonKey(name: 'vehicle_brand') String vehicleBrand,
      @JsonKey(name: 'vehicle_number') String vehicleNumber,
      @JsonKey(name: 'rating') double rating});
}

/// @nodoc
class _$NearByDriverCopyWithImpl<$Res, $Val extends NearByDriver>
    implements $NearByDriverCopyWith<$Res> {
  _$NearByDriverCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NearByDriver
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firebaseUid = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? profilePhoto = freezed,
    Object? vehicleType = null,
    Object? vehicleBrand = null,
    Object? vehicleNumber = null,
    Object? rating = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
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
      profilePhoto: freezed == profilePhoto
          ? _value.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleBrand: null == vehicleBrand
          ? _value.vehicleBrand
          : vehicleBrand // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleNumber: null == vehicleNumber
          ? _value.vehicleNumber
          : vehicleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NearByDriverImplCopyWith<$Res>
    implements $NearByDriverCopyWith<$Res> {
  factory _$$NearByDriverImplCopyWith(
          _$NearByDriverImpl value, $Res Function(_$NearByDriverImpl) then) =
      __$$NearByDriverImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'firebase_uid') String firebaseUid,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(name: 'profile_photo') String? profilePhoto,
      @JsonKey(name: 'vehicle_type') String vehicleType,
      @JsonKey(name: 'vehicle_brand') String vehicleBrand,
      @JsonKey(name: 'vehicle_number') String vehicleNumber,
      @JsonKey(name: 'rating') double rating});
}

/// @nodoc
class __$$NearByDriverImplCopyWithImpl<$Res>
    extends _$NearByDriverCopyWithImpl<$Res, _$NearByDriverImpl>
    implements _$$NearByDriverImplCopyWith<$Res> {
  __$$NearByDriverImplCopyWithImpl(
      _$NearByDriverImpl _value, $Res Function(_$NearByDriverImpl) _then)
      : super(_value, _then);

  /// Create a copy of NearByDriver
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firebaseUid = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? profilePhoto = freezed,
    Object? vehicleType = null,
    Object? vehicleBrand = null,
    Object? vehicleNumber = null,
    Object? rating = null,
  }) {
    return _then(_$NearByDriverImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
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
      profilePhoto: freezed == profilePhoto
          ? _value.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleBrand: null == vehicleBrand
          ? _value.vehicleBrand
          : vehicleBrand // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleNumber: null == vehicleNumber
          ? _value.vehicleNumber
          : vehicleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NearByDriverImpl implements _NearByDriver {
  const _$NearByDriverImpl(
      {@JsonKey(name: 'id') required this.id,
      @JsonKey(name: 'firebase_uid') required this.firebaseUid,
      @JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      @JsonKey(name: 'profile_photo') required this.profilePhoto,
      @JsonKey(name: 'vehicle_type') required this.vehicleType,
      @JsonKey(name: 'vehicle_brand') required this.vehicleBrand,
      @JsonKey(name: 'vehicle_number') required this.vehicleNumber,
      @JsonKey(name: 'rating') required this.rating});

  factory _$NearByDriverImpl.fromJson(Map<String, dynamic> json) =>
      _$$NearByDriverImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int id;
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
  @JsonKey(name: 'profile_photo')
  final String? profilePhoto;
  @override
  @JsonKey(name: 'vehicle_type')
  final String vehicleType;
  @override
  @JsonKey(name: 'vehicle_brand')
  final String vehicleBrand;
  @override
  @JsonKey(name: 'vehicle_number')
  final String vehicleNumber;
  @override
  @JsonKey(name: 'rating')
  final double rating;

  @override
  String toString() {
    return 'NearByDriver(id: $id, firebaseUid: $firebaseUid, firstName: $firstName, lastName: $lastName, profilePhoto: $profilePhoto, vehicleType: $vehicleType, vehicleBrand: $vehicleBrand, vehicleNumber: $vehicleNumber, rating: $rating)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NearByDriverImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firebaseUid, firebaseUid) ||
                other.firebaseUid == firebaseUid) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.vehicleBrand, vehicleBrand) ||
                other.vehicleBrand == vehicleBrand) &&
            (identical(other.vehicleNumber, vehicleNumber) ||
                other.vehicleNumber == vehicleNumber) &&
            (identical(other.rating, rating) || other.rating == rating));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, firebaseUid, firstName,
      lastName, profilePhoto, vehicleType, vehicleBrand, vehicleNumber, rating);

  /// Create a copy of NearByDriver
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NearByDriverImplCopyWith<_$NearByDriverImpl> get copyWith =>
      __$$NearByDriverImplCopyWithImpl<_$NearByDriverImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NearByDriverImplToJson(
      this,
    );
  }
}

abstract class _NearByDriver implements NearByDriver {
  const factory _NearByDriver(
          {@JsonKey(name: 'id') required final int id,
          @JsonKey(name: 'firebase_uid') required final String firebaseUid,
          @JsonKey(name: 'first_name') required final String firstName,
          @JsonKey(name: 'last_name') required final String lastName,
          @JsonKey(name: 'profile_photo') required final String? profilePhoto,
          @JsonKey(name: 'vehicle_type') required final String vehicleType,
          @JsonKey(name: 'vehicle_brand') required final String vehicleBrand,
          @JsonKey(name: 'vehicle_number') required final String vehicleNumber,
          @JsonKey(name: 'rating') required final double rating}) =
      _$NearByDriverImpl;

  factory _NearByDriver.fromJson(Map<String, dynamic> json) =
      _$NearByDriverImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int get id;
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
  @JsonKey(name: 'profile_photo')
  String? get profilePhoto;
  @override
  @JsonKey(name: 'vehicle_type')
  String get vehicleType;
  @override
  @JsonKey(name: 'vehicle_brand')
  String get vehicleBrand;
  @override
  @JsonKey(name: 'vehicle_number')
  String get vehicleNumber;
  @override
  @JsonKey(name: 'rating')
  double get rating;

  /// Create a copy of NearByDriver
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NearByDriverImplCopyWith<_$NearByDriverImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
