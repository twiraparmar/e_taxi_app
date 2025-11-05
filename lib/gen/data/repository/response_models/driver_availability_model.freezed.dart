// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/driver_availability_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DriverAvailability _$DriverAvailabilityFromJson(Map<String, dynamic> json) {
  return _DriverAvailability.fromJson(json);
}

/// @nodoc
mixin _$DriverAvailability {
  @JsonKey(name: 'is_available')
  bool get isAvailable => throw _privateConstructorUsedError;

  /// Serializes this DriverAvailability to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverAvailability
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverAvailabilityCopyWith<DriverAvailability> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverAvailabilityCopyWith<$Res> {
  factory $DriverAvailabilityCopyWith(
          DriverAvailability value, $Res Function(DriverAvailability) then) =
      _$DriverAvailabilityCopyWithImpl<$Res, DriverAvailability>;
  @useResult
  $Res call({@JsonKey(name: 'is_available') bool isAvailable});
}

/// @nodoc
class _$DriverAvailabilityCopyWithImpl<$Res, $Val extends DriverAvailability>
    implements $DriverAvailabilityCopyWith<$Res> {
  _$DriverAvailabilityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverAvailability
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isAvailable = null,
  }) {
    return _then(_value.copyWith(
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DriverAvailabilityImplCopyWith<$Res>
    implements $DriverAvailabilityCopyWith<$Res> {
  factory _$$DriverAvailabilityImplCopyWith(_$DriverAvailabilityImpl value,
          $Res Function(_$DriverAvailabilityImpl) then) =
      __$$DriverAvailabilityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'is_available') bool isAvailable});
}

/// @nodoc
class __$$DriverAvailabilityImplCopyWithImpl<$Res>
    extends _$DriverAvailabilityCopyWithImpl<$Res, _$DriverAvailabilityImpl>
    implements _$$DriverAvailabilityImplCopyWith<$Res> {
  __$$DriverAvailabilityImplCopyWithImpl(_$DriverAvailabilityImpl _value,
      $Res Function(_$DriverAvailabilityImpl) _then)
      : super(_value, _then);

  /// Create a copy of DriverAvailability
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isAvailable = null,
  }) {
    return _then(_$DriverAvailabilityImpl(
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverAvailabilityImpl implements _DriverAvailability {
  const _$DriverAvailabilityImpl(
      {@JsonKey(name: 'is_available') required this.isAvailable});

  factory _$DriverAvailabilityImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverAvailabilityImplFromJson(json);

  @override
  @JsonKey(name: 'is_available')
  final bool isAvailable;

  @override
  String toString() {
    return 'DriverAvailability(isAvailable: $isAvailable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverAvailabilityImpl &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isAvailable);

  /// Create a copy of DriverAvailability
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverAvailabilityImplCopyWith<_$DriverAvailabilityImpl> get copyWith =>
      __$$DriverAvailabilityImplCopyWithImpl<_$DriverAvailabilityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverAvailabilityImplToJson(
      this,
    );
  }
}

abstract class _DriverAvailability implements DriverAvailability {
  const factory _DriverAvailability(
          {@JsonKey(name: 'is_available') required final bool isAvailable}) =
      _$DriverAvailabilityImpl;

  factory _DriverAvailability.fromJson(Map<String, dynamic> json) =
      _$DriverAvailabilityImpl.fromJson;

  @override
  @JsonKey(name: 'is_available')
  bool get isAvailable;

  /// Create a copy of DriverAvailability
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverAvailabilityImplCopyWith<_$DriverAvailabilityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
