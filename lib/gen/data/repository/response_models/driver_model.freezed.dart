// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/driver_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Driver _$DriverFromJson(Map<String, dynamic> json) {
  return _Driver.fromJson(json);
}

/// @nodoc
mixin _$Driver {
  @JsonKey(name: 'license_number')
  String? get licenseNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'license_expiry_date')
  String? get licenseExpiryDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'driving_license_front')
  String? get drivingLicenseFront => throw _privateConstructorUsedError;
  @JsonKey(name: 'driving_license_back')
  String? get drivingLicenseBack => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_type')
  String? get vehicleType => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_brand')
  String? get vehicleBrand => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_number')
  String? get vehicleNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_manufacture_year')
  int? get vehicleManufactureYear => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_photo')
  String? get vehiclePhoto => throw _privateConstructorUsedError;
  @JsonKey(name: 'soat_photo')
  String? get soatPhoto => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_verified')
  bool get isVerified => throw _privateConstructorUsedError;

  /// Serializes this Driver to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Driver
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverCopyWith<Driver> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverCopyWith<$Res> {
  factory $DriverCopyWith(Driver value, $Res Function(Driver) then) =
      _$DriverCopyWithImpl<$Res, Driver>;
  @useResult
  $Res call(
      {@JsonKey(name: 'license_number') String? licenseNumber,
      @JsonKey(name: 'license_expiry_date') String? licenseExpiryDate,
      @JsonKey(name: 'driving_license_front') String? drivingLicenseFront,
      @JsonKey(name: 'driving_license_back') String? drivingLicenseBack,
      @JsonKey(name: 'vehicle_type') String? vehicleType,
      @JsonKey(name: 'vehicle_brand') String? vehicleBrand,
      @JsonKey(name: 'vehicle_number') String? vehicleNumber,
      @JsonKey(name: 'vehicle_manufacture_year') int? vehicleManufactureYear,
      @JsonKey(name: 'vehicle_photo') String? vehiclePhoto,
      @JsonKey(name: 'soat_photo') String? soatPhoto,
      @JsonKey(name: 'is_verified') bool isVerified});
}

/// @nodoc
class _$DriverCopyWithImpl<$Res, $Val extends Driver>
    implements $DriverCopyWith<$Res> {
  _$DriverCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Driver
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? licenseNumber = freezed,
    Object? licenseExpiryDate = freezed,
    Object? drivingLicenseFront = freezed,
    Object? drivingLicenseBack = freezed,
    Object? vehicleType = freezed,
    Object? vehicleBrand = freezed,
    Object? vehicleNumber = freezed,
    Object? vehicleManufactureYear = freezed,
    Object? vehiclePhoto = freezed,
    Object? soatPhoto = freezed,
    Object? isVerified = null,
  }) {
    return _then(_value.copyWith(
      licenseNumber: freezed == licenseNumber
          ? _value.licenseNumber
          : licenseNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseExpiryDate: freezed == licenseExpiryDate
          ? _value.licenseExpiryDate
          : licenseExpiryDate // ignore: cast_nullable_to_non_nullable
              as String?,
      drivingLicenseFront: freezed == drivingLicenseFront
          ? _value.drivingLicenseFront
          : drivingLicenseFront // ignore: cast_nullable_to_non_nullable
              as String?,
      drivingLicenseBack: freezed == drivingLicenseBack
          ? _value.drivingLicenseBack
          : drivingLicenseBack // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleType: freezed == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleBrand: freezed == vehicleBrand
          ? _value.vehicleBrand
          : vehicleBrand // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleNumber: freezed == vehicleNumber
          ? _value.vehicleNumber
          : vehicleNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleManufactureYear: freezed == vehicleManufactureYear
          ? _value.vehicleManufactureYear
          : vehicleManufactureYear // ignore: cast_nullable_to_non_nullable
              as int?,
      vehiclePhoto: freezed == vehiclePhoto
          ? _value.vehiclePhoto
          : vehiclePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      soatPhoto: freezed == soatPhoto
          ? _value.soatPhoto
          : soatPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DriverImplCopyWith<$Res> implements $DriverCopyWith<$Res> {
  factory _$$DriverImplCopyWith(
          _$DriverImpl value, $Res Function(_$DriverImpl) then) =
      __$$DriverImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'license_number') String? licenseNumber,
      @JsonKey(name: 'license_expiry_date') String? licenseExpiryDate,
      @JsonKey(name: 'driving_license_front') String? drivingLicenseFront,
      @JsonKey(name: 'driving_license_back') String? drivingLicenseBack,
      @JsonKey(name: 'vehicle_type') String? vehicleType,
      @JsonKey(name: 'vehicle_brand') String? vehicleBrand,
      @JsonKey(name: 'vehicle_number') String? vehicleNumber,
      @JsonKey(name: 'vehicle_manufacture_year') int? vehicleManufactureYear,
      @JsonKey(name: 'vehicle_photo') String? vehiclePhoto,
      @JsonKey(name: 'soat_photo') String? soatPhoto,
      @JsonKey(name: 'is_verified') bool isVerified});
}

/// @nodoc
class __$$DriverImplCopyWithImpl<$Res>
    extends _$DriverCopyWithImpl<$Res, _$DriverImpl>
    implements _$$DriverImplCopyWith<$Res> {
  __$$DriverImplCopyWithImpl(
      _$DriverImpl _value, $Res Function(_$DriverImpl) _then)
      : super(_value, _then);

  /// Create a copy of Driver
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? licenseNumber = freezed,
    Object? licenseExpiryDate = freezed,
    Object? drivingLicenseFront = freezed,
    Object? drivingLicenseBack = freezed,
    Object? vehicleType = freezed,
    Object? vehicleBrand = freezed,
    Object? vehicleNumber = freezed,
    Object? vehicleManufactureYear = freezed,
    Object? vehiclePhoto = freezed,
    Object? soatPhoto = freezed,
    Object? isVerified = null,
  }) {
    return _then(_$DriverImpl(
      licenseNumber: freezed == licenseNumber
          ? _value.licenseNumber
          : licenseNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseExpiryDate: freezed == licenseExpiryDate
          ? _value.licenseExpiryDate
          : licenseExpiryDate // ignore: cast_nullable_to_non_nullable
              as String?,
      drivingLicenseFront: freezed == drivingLicenseFront
          ? _value.drivingLicenseFront
          : drivingLicenseFront // ignore: cast_nullable_to_non_nullable
              as String?,
      drivingLicenseBack: freezed == drivingLicenseBack
          ? _value.drivingLicenseBack
          : drivingLicenseBack // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleType: freezed == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleBrand: freezed == vehicleBrand
          ? _value.vehicleBrand
          : vehicleBrand // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleNumber: freezed == vehicleNumber
          ? _value.vehicleNumber
          : vehicleNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      vehicleManufactureYear: freezed == vehicleManufactureYear
          ? _value.vehicleManufactureYear
          : vehicleManufactureYear // ignore: cast_nullable_to_non_nullable
              as int?,
      vehiclePhoto: freezed == vehiclePhoto
          ? _value.vehiclePhoto
          : vehiclePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      soatPhoto: freezed == soatPhoto
          ? _value.soatPhoto
          : soatPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverImpl extends _Driver {
  const _$DriverImpl(
      {@JsonKey(name: 'license_number') required this.licenseNumber,
      @JsonKey(name: 'license_expiry_date') required this.licenseExpiryDate,
      @JsonKey(name: 'driving_license_front') required this.drivingLicenseFront,
      @JsonKey(name: 'driving_license_back') required this.drivingLicenseBack,
      @JsonKey(name: 'vehicle_type') required this.vehicleType,
      @JsonKey(name: 'vehicle_brand') required this.vehicleBrand,
      @JsonKey(name: 'vehicle_number') required this.vehicleNumber,
      @JsonKey(name: 'vehicle_manufacture_year')
      required this.vehicleManufactureYear,
      @JsonKey(name: 'vehicle_photo') required this.vehiclePhoto,
      @JsonKey(name: 'soat_photo') required this.soatPhoto,
      @JsonKey(name: 'is_verified') required this.isVerified})
      : super._();

  factory _$DriverImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverImplFromJson(json);

  @override
  @JsonKey(name: 'license_number')
  final String? licenseNumber;
  @override
  @JsonKey(name: 'license_expiry_date')
  final String? licenseExpiryDate;
  @override
  @JsonKey(name: 'driving_license_front')
  final String? drivingLicenseFront;
  @override
  @JsonKey(name: 'driving_license_back')
  final String? drivingLicenseBack;
  @override
  @JsonKey(name: 'vehicle_type')
  final String? vehicleType;
  @override
  @JsonKey(name: 'vehicle_brand')
  final String? vehicleBrand;
  @override
  @JsonKey(name: 'vehicle_number')
  final String? vehicleNumber;
  @override
  @JsonKey(name: 'vehicle_manufacture_year')
  final int? vehicleManufactureYear;
  @override
  @JsonKey(name: 'vehicle_photo')
  final String? vehiclePhoto;
  @override
  @JsonKey(name: 'soat_photo')
  final String? soatPhoto;
  @override
  @JsonKey(name: 'is_verified')
  final bool isVerified;

  @override
  String toString() {
    return 'Driver(licenseNumber: $licenseNumber, licenseExpiryDate: $licenseExpiryDate, drivingLicenseFront: $drivingLicenseFront, drivingLicenseBack: $drivingLicenseBack, vehicleType: $vehicleType, vehicleBrand: $vehicleBrand, vehicleNumber: $vehicleNumber, vehicleManufactureYear: $vehicleManufactureYear, vehiclePhoto: $vehiclePhoto, soatPhoto: $soatPhoto, isVerified: $isVerified)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverImpl &&
            (identical(other.licenseNumber, licenseNumber) ||
                other.licenseNumber == licenseNumber) &&
            (identical(other.licenseExpiryDate, licenseExpiryDate) ||
                other.licenseExpiryDate == licenseExpiryDate) &&
            (identical(other.drivingLicenseFront, drivingLicenseFront) ||
                other.drivingLicenseFront == drivingLicenseFront) &&
            (identical(other.drivingLicenseBack, drivingLicenseBack) ||
                other.drivingLicenseBack == drivingLicenseBack) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.vehicleBrand, vehicleBrand) ||
                other.vehicleBrand == vehicleBrand) &&
            (identical(other.vehicleNumber, vehicleNumber) ||
                other.vehicleNumber == vehicleNumber) &&
            (identical(other.vehicleManufactureYear, vehicleManufactureYear) ||
                other.vehicleManufactureYear == vehicleManufactureYear) &&
            (identical(other.vehiclePhoto, vehiclePhoto) ||
                other.vehiclePhoto == vehiclePhoto) &&
            (identical(other.soatPhoto, soatPhoto) ||
                other.soatPhoto == soatPhoto) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      licenseNumber,
      licenseExpiryDate,
      drivingLicenseFront,
      drivingLicenseBack,
      vehicleType,
      vehicleBrand,
      vehicleNumber,
      vehicleManufactureYear,
      vehiclePhoto,
      soatPhoto,
      isVerified);

  /// Create a copy of Driver
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverImplCopyWith<_$DriverImpl> get copyWith =>
      __$$DriverImplCopyWithImpl<_$DriverImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverImplToJson(
      this,
    );
  }
}

abstract class _Driver extends Driver {
  const factory _Driver(
      {@JsonKey(name: 'license_number') required final String? licenseNumber,
      @JsonKey(name: 'license_expiry_date')
      required final String? licenseExpiryDate,
      @JsonKey(name: 'driving_license_front')
      required final String? drivingLicenseFront,
      @JsonKey(name: 'driving_license_back')
      required final String? drivingLicenseBack,
      @JsonKey(name: 'vehicle_type') required final String? vehicleType,
      @JsonKey(name: 'vehicle_brand') required final String? vehicleBrand,
      @JsonKey(name: 'vehicle_number') required final String? vehicleNumber,
      @JsonKey(name: 'vehicle_manufacture_year')
      required final int? vehicleManufactureYear,
      @JsonKey(name: 'vehicle_photo') required final String? vehiclePhoto,
      @JsonKey(name: 'soat_photo') required final String? soatPhoto,
      @JsonKey(name: 'is_verified')
      required final bool isVerified}) = _$DriverImpl;
  const _Driver._() : super._();

  factory _Driver.fromJson(Map<String, dynamic> json) = _$DriverImpl.fromJson;

  @override
  @JsonKey(name: 'license_number')
  String? get licenseNumber;
  @override
  @JsonKey(name: 'license_expiry_date')
  String? get licenseExpiryDate;
  @override
  @JsonKey(name: 'driving_license_front')
  String? get drivingLicenseFront;
  @override
  @JsonKey(name: 'driving_license_back')
  String? get drivingLicenseBack;
  @override
  @JsonKey(name: 'vehicle_type')
  String? get vehicleType;
  @override
  @JsonKey(name: 'vehicle_brand')
  String? get vehicleBrand;
  @override
  @JsonKey(name: 'vehicle_number')
  String? get vehicleNumber;
  @override
  @JsonKey(name: 'vehicle_manufacture_year')
  int? get vehicleManufactureYear;
  @override
  @JsonKey(name: 'vehicle_photo')
  String? get vehiclePhoto;
  @override
  @JsonKey(name: 'soat_photo')
  String? get soatPhoto;
  @override
  @JsonKey(name: 'is_verified')
  bool get isVerified;

  /// Create a copy of Driver
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverImplCopyWith<_$DriverImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
