// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/firebase/models/user_last_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserLastLocation _$UserLastLocationFromJson(Map<String, dynamic> json) {
  return _UserLastLocation.fromJson(json);
}

/// @nodoc
mixin _$UserLastLocation {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String get geoHash => throw _privateConstructorUsedError;
  int get lastUpdated => throw _privateConstructorUsedError;
  double get heading => throw _privateConstructorUsedError;

  /// Serializes this UserLastLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserLastLocationCopyWith<UserLastLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserLastLocationCopyWith<$Res> {
  factory $UserLastLocationCopyWith(
          UserLastLocation value, $Res Function(UserLastLocation) then) =
      _$UserLastLocationCopyWithImpl<$Res, UserLastLocation>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String geoHash,
      int lastUpdated,
      double heading});
}

/// @nodoc
class _$UserLastLocationCopyWithImpl<$Res, $Val extends UserLastLocation>
    implements $UserLastLocationCopyWith<$Res> {
  _$UserLastLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? geoHash = null,
    Object? lastUpdated = null,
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
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserLastLocationImplCopyWith<$Res>
    implements $UserLastLocationCopyWith<$Res> {
  factory _$$UserLastLocationImplCopyWith(_$UserLastLocationImpl value,
          $Res Function(_$UserLastLocationImpl) then) =
      __$$UserLastLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String geoHash,
      int lastUpdated,
      double heading});
}

/// @nodoc
class __$$UserLastLocationImplCopyWithImpl<$Res>
    extends _$UserLastLocationCopyWithImpl<$Res, _$UserLastLocationImpl>
    implements _$$UserLastLocationImplCopyWith<$Res> {
  __$$UserLastLocationImplCopyWithImpl(_$UserLastLocationImpl _value,
      $Res Function(_$UserLastLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? geoHash = null,
    Object? lastUpdated = null,
    Object? heading = null,
  }) {
    return _then(_$UserLastLocationImpl(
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
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserLastLocationImpl implements _UserLastLocation {
  const _$UserLastLocationImpl(
      {required this.latitude,
      required this.longitude,
      required this.geoHash,
      required this.lastUpdated,
      this.heading = 0});

  factory _$UserLastLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserLastLocationImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String geoHash;
  @override
  final int lastUpdated;
  @override
  @JsonKey()
  final double heading;

  @override
  String toString() {
    return 'UserLastLocation(latitude: $latitude, longitude: $longitude, geoHash: $geoHash, lastUpdated: $lastUpdated, heading: $heading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserLastLocationImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.geoHash, geoHash) || other.geoHash == geoHash) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.heading, heading) || other.heading == heading));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, latitude, longitude, geoHash, lastUpdated, heading);

  /// Create a copy of UserLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserLastLocationImplCopyWith<_$UserLastLocationImpl> get copyWith =>
      __$$UserLastLocationImplCopyWithImpl<_$UserLastLocationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserLastLocationImplToJson(
      this,
    );
  }
}

abstract class _UserLastLocation implements UserLastLocation {
  const factory _UserLastLocation(
      {required final double latitude,
      required final double longitude,
      required final String geoHash,
      required final int lastUpdated,
      final double heading}) = _$UserLastLocationImpl;

  factory _UserLastLocation.fromJson(Map<String, dynamic> json) =
      _$UserLastLocationImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String get geoHash;
  @override
  int get lastUpdated;
  @override
  double get heading;

  /// Create a copy of UserLastLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserLastLocationImplCopyWith<_$UserLastLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
