// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/geo_address_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GeoAddress _$GeoAddressFromJson(Map<String, dynamic> json) {
  return _GeoAddress.fromJson(json);
}

/// @nodoc
mixin _$GeoAddress {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;

  /// Serializes this GeoAddress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GeoAddress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GeoAddressCopyWith<GeoAddress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GeoAddressCopyWith<$Res> {
  factory $GeoAddressCopyWith(
          GeoAddress value, $Res Function(GeoAddress) then) =
      _$GeoAddressCopyWithImpl<$Res, GeoAddress>;
  @useResult
  $Res call({double latitude, double longitude, String address});
}

/// @nodoc
class _$GeoAddressCopyWithImpl<$Res, $Val extends GeoAddress>
    implements $GeoAddressCopyWith<$Res> {
  _$GeoAddressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GeoAddress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = null,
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
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GeoAddressImplCopyWith<$Res>
    implements $GeoAddressCopyWith<$Res> {
  factory _$$GeoAddressImplCopyWith(
          _$GeoAddressImpl value, $Res Function(_$GeoAddressImpl) then) =
      __$$GeoAddressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double latitude, double longitude, String address});
}

/// @nodoc
class __$$GeoAddressImplCopyWithImpl<$Res>
    extends _$GeoAddressCopyWithImpl<$Res, _$GeoAddressImpl>
    implements _$$GeoAddressImplCopyWith<$Res> {
  __$$GeoAddressImplCopyWithImpl(
      _$GeoAddressImpl _value, $Res Function(_$GeoAddressImpl) _then)
      : super(_value, _then);

  /// Create a copy of GeoAddress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = null,
  }) {
    return _then(_$GeoAddressImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GeoAddressImpl implements _GeoAddress {
  const _$GeoAddressImpl(
      {required this.latitude, required this.longitude, required this.address});

  factory _$GeoAddressImpl.fromJson(Map<String, dynamic> json) =>
      _$$GeoAddressImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String address;

  @override
  String toString() {
    return 'GeoAddress(latitude: $latitude, longitude: $longitude, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GeoAddressImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, address);

  /// Create a copy of GeoAddress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GeoAddressImplCopyWith<_$GeoAddressImpl> get copyWith =>
      __$$GeoAddressImplCopyWithImpl<_$GeoAddressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GeoAddressImplToJson(
      this,
    );
  }
}

abstract class _GeoAddress implements GeoAddress {
  const factory _GeoAddress(
      {required final double latitude,
      required final double longitude,
      required final String address}) = _$GeoAddressImpl;

  factory _GeoAddress.fromJson(Map<String, dynamic> json) =
      _$GeoAddressImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String get address;

  /// Create a copy of GeoAddress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GeoAddressImplCopyWith<_$GeoAddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
