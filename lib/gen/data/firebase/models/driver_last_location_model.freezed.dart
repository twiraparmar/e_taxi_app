// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/firebase/models/driver_last_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DriverLastLocation _$DriverLastLocationFromJson(Map<String, dynamic> json) {
  return _DriverLastLocation.fromJson(json);
}

/// @nodoc
mixin _$DriverLastLocation {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String get geoHash => throw _privateConstructorUsedError;
  int get lastUpdated => throw _privateConstructorUsedError;
  String get vehicleType => throw _privateConstructorUsedError;
  double get heading => throw _privateConstructorUsedError;

  /// Serializes this DriverLastLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverLastLocationCopyWith<DriverLastLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverLastLocationCopyWith<$Res> {
  factory $DriverLastLocationCopyWith(
          DriverLastLocation value, $Res Function(DriverLastLocation) then) =
      _$DriverLastLocationCopyWithImpl<$Res, DriverLastLocation>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String geoHash,
      int lastUpdated,
      String vehicleType,
      double heading});
}

/// @nodoc
class _$DriverLastLocationCopyWithImpl<$Res, $Val extends DriverLastLocation>
    implements $DriverLastLocationCopyWith<$Res> {
  _$DriverLastLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? geoHash = null,
    Object? lastUpdated = null,
    Object? vehicleType = null,
    Object? heading = null,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      geoHash: null == geoHash
          ? _value.geoHash
          : geoHash // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as int,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DriverLastLocationImplCopyWith<$Res>
    implements $DriverLastLocationCopyWith<$Res> {
  factory _$$DriverLastLocationImplCopyWith(_$DriverLastLocationImpl value,
          $Res Function(_$DriverLastLocationImpl) then) =
      __$$DriverLastLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String geoHash,
      int lastUpdated,
      String vehicleType,
      double heading});
}

/// @nodoc
class __$$DriverLastLocationImplCopyWithImpl<$Res>
    extends _$DriverLastLocationCopyWithImpl<$Res, _$DriverLastLocationImpl>
    implements _$$DriverLastLocationImplCopyWith<$Res> {
  __$$DriverLastLocationImplCopyWithImpl(_$DriverLastLocationImpl _value,
      $Res Function(_$DriverLastLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of DriverLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? geoHash = null,
    Object? lastUpdated = null,
    Object? vehicleType = null,
    Object? heading = null,
  }) {
    return _then(_$DriverLastLocationImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      geoHash: null == geoHash
          ? _value.geoHash
          : geoHash // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as int,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverLastLocationImpl implements _DriverLastLocation {
  const _$DriverLastLocationImpl(
      {required this.latitude,
      required this.longitude,
      required this.geoHash,
      required this.lastUpdated,
      required this.vehicleType,
      this.heading = 0});

  factory _$DriverLastLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverLastLocationImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String geoHash;
  @override
  final int lastUpdated;
  @override
  final String vehicleType;
  @override
  @JsonKey()
  final double heading;

  @override
  String toString() {
    return 'DriverLastLocation(latitude: $latitude, longitude: $longitude, geoHash: $geoHash, lastUpdated: $lastUpdated, vehicleType: $vehicleType, heading: $heading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverLastLocationImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.geoHash, geoHash) || other.geoHash == geoHash) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.heading, heading) || other.heading == heading));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, geoHash,
      lastUpdated, vehicleType, heading);

  /// Create a copy of DriverLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverLastLocationImplCopyWith<_$DriverLastLocationImpl> get copyWith =>
      __$$DriverLastLocationImplCopyWithImpl<_$DriverLastLocationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverLastLocationImplToJson(
      this,
    );
  }
}

abstract class _DriverLastLocation implements DriverLastLocation {
  const factory _DriverLastLocation(
      {required final double latitude,
      required final double longitude,
      required final String geoHash,
      required final int lastUpdated,
      required final String vehicleType,
      final double heading}) = _$DriverLastLocationImpl;

  factory _DriverLastLocation.fromJson(Map<String, dynamic> json) =
      _$DriverLastLocationImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String get geoHash;
  @override
  int get lastUpdated;
  @override
  String get vehicleType;
  @override
  double get heading;

  /// Create a copy of DriverLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverLastLocationImplCopyWith<_$DriverLastLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
