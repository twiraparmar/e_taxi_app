// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/trip_cost_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TripCost _$TripCostFromJson(Map<String, dynamic> json) {
  return _TripCost.fromJson(json);
}

/// @nodoc
mixin _$TripCost {
  @JsonKey(name: 'total_cost')
  double get totalCost => throw _privateConstructorUsedError;

  /// Serializes this TripCost to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TripCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TripCostCopyWith<TripCost> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TripCostCopyWith<$Res> {
  factory $TripCostCopyWith(TripCost value, $Res Function(TripCost) then) =
      _$TripCostCopyWithImpl<$Res, TripCost>;
  @useResult
  $Res call({@JsonKey(name: 'total_cost') double totalCost});
}

/// @nodoc
class _$TripCostCopyWithImpl<$Res, $Val extends TripCost>
    implements $TripCostCopyWith<$Res> {
  _$TripCostCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TripCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCost = null,
  }) {
    return _then(_value.copyWith(
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TripCostImplCopyWith<$Res>
    implements $TripCostCopyWith<$Res> {
  factory _$$TripCostImplCopyWith(
          _$TripCostImpl value, $Res Function(_$TripCostImpl) then) =
      __$$TripCostImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'total_cost') double totalCost});
}

/// @nodoc
class __$$TripCostImplCopyWithImpl<$Res>
    extends _$TripCostCopyWithImpl<$Res, _$TripCostImpl>
    implements _$$TripCostImplCopyWith<$Res> {
  __$$TripCostImplCopyWithImpl(
      _$TripCostImpl _value, $Res Function(_$TripCostImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCost = null,
  }) {
    return _then(_$TripCostImpl(
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TripCostImpl implements _TripCost {
  const _$TripCostImpl({@JsonKey(name: 'total_cost') required this.totalCost});

  factory _$TripCostImpl.fromJson(Map<String, dynamic> json) =>
      _$$TripCostImplFromJson(json);

  @override
  @JsonKey(name: 'total_cost')
  final double totalCost;

  @override
  String toString() {
    return 'TripCost(totalCost: $totalCost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripCostImpl &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalCost);

  /// Create a copy of TripCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripCostImplCopyWith<_$TripCostImpl> get copyWith =>
      __$$TripCostImplCopyWithImpl<_$TripCostImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TripCostImplToJson(
      this,
    );
  }
}

abstract class _TripCost implements TripCost {
  const factory _TripCost(
          {@JsonKey(name: 'total_cost') required final double totalCost}) =
      _$TripCostImpl;

  factory _TripCost.fromJson(Map<String, dynamic> json) =
      _$TripCostImpl.fromJson;

  @override
  @JsonKey(name: 'total_cost')
  double get totalCost;

  /// Create a copy of TripCost
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripCostImplCopyWith<_$TripCostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
