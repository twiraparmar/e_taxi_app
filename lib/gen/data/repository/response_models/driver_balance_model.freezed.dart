// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/driver_balance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DriverBalance _$DriverBalanceFromJson(Map<String, dynamic> json) {
  return _DriverBalance.fromJson(json);
}

/// @nodoc
mixin _$DriverBalance {
  @JsonKey(name: 'current_balance')
  double get currentBalance => throw _privateConstructorUsedError;

  /// Serializes this DriverBalance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DriverBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DriverBalanceCopyWith<DriverBalance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DriverBalanceCopyWith<$Res> {
  factory $DriverBalanceCopyWith(
          DriverBalance value, $Res Function(DriverBalance) then) =
      _$DriverBalanceCopyWithImpl<$Res, DriverBalance>;
  @useResult
  $Res call({@JsonKey(name: 'current_balance') double currentBalance});
}

/// @nodoc
class _$DriverBalanceCopyWithImpl<$Res, $Val extends DriverBalance>
    implements $DriverBalanceCopyWith<$Res> {
  _$DriverBalanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DriverBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentBalance = null,
  }) {
    return _then(_value.copyWith(
      currentBalance: null == currentBalance
          ? _value.currentBalance
          : currentBalance // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DriverBalanceImplCopyWith<$Res>
    implements $DriverBalanceCopyWith<$Res> {
  factory _$$DriverBalanceImplCopyWith(
          _$DriverBalanceImpl value, $Res Function(_$DriverBalanceImpl) then) =
      __$$DriverBalanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'current_balance') double currentBalance});
}

/// @nodoc
class __$$DriverBalanceImplCopyWithImpl<$Res>
    extends _$DriverBalanceCopyWithImpl<$Res, _$DriverBalanceImpl>
    implements _$$DriverBalanceImplCopyWith<$Res> {
  __$$DriverBalanceImplCopyWithImpl(
      _$DriverBalanceImpl _value, $Res Function(_$DriverBalanceImpl) _then)
      : super(_value, _then);

  /// Create a copy of DriverBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentBalance = null,
  }) {
    return _then(_$DriverBalanceImpl(
      currentBalance: null == currentBalance
          ? _value.currentBalance
          : currentBalance // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverBalanceImpl implements _DriverBalance {
  const _$DriverBalanceImpl(
      {@JsonKey(name: 'current_balance') required this.currentBalance});

  factory _$DriverBalanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverBalanceImplFromJson(json);

  @override
  @JsonKey(name: 'current_balance')
  final double currentBalance;

  @override
  String toString() {
    return 'DriverBalance(currentBalance: $currentBalance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverBalanceImpl &&
            (identical(other.currentBalance, currentBalance) ||
                other.currentBalance == currentBalance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currentBalance);

  /// Create a copy of DriverBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverBalanceImplCopyWith<_$DriverBalanceImpl> get copyWith =>
      __$$DriverBalanceImplCopyWithImpl<_$DriverBalanceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverBalanceImplToJson(
      this,
    );
  }
}

abstract class _DriverBalance implements DriverBalance {
  const factory _DriverBalance(
      {@JsonKey(name: 'current_balance')
      required final double currentBalance}) = _$DriverBalanceImpl;

  factory _DriverBalance.fromJson(Map<String, dynamic> json) =
      _$DriverBalanceImpl.fromJson;

  @override
  @JsonKey(name: 'current_balance')
  double get currentBalance;

  /// Create a copy of DriverBalance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverBalanceImplCopyWith<_$DriverBalanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
