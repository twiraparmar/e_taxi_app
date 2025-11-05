// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/user_rating_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserRating _$UserRatingFromJson(Map<String, dynamic> json) {
  return _UserRating.fromJson(json);
}

/// @nodoc
mixin _$UserRating {
  @JsonKey(name: 'rating_as_user')
  double get ratingAsUser => throw _privateConstructorUsedError;
  @JsonKey(name: 'rating_as_driver')
  double get ratingAsDriver => throw _privateConstructorUsedError;

  /// Serializes this UserRating to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserRating
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserRatingCopyWith<UserRating> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserRatingCopyWith<$Res> {
  factory $UserRatingCopyWith(
          UserRating value, $Res Function(UserRating) then) =
      _$UserRatingCopyWithImpl<$Res, UserRating>;
  @useResult
  $Res call(
      {@JsonKey(name: 'rating_as_user') double ratingAsUser,
      @JsonKey(name: 'rating_as_driver') double ratingAsDriver});
}

/// @nodoc
class _$UserRatingCopyWithImpl<$Res, $Val extends UserRating>
    implements $UserRatingCopyWith<$Res> {
  _$UserRatingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserRating
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ratingAsUser = null,
    Object? ratingAsDriver = null,
  }) {
    return _then(_value.copyWith(
      ratingAsUser: null == ratingAsUser
          ? _value.ratingAsUser
          : ratingAsUser // ignore: cast_nullable_to_non_nullable
              as double,
      ratingAsDriver: null == ratingAsDriver
          ? _value.ratingAsDriver
          : ratingAsDriver // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserRatingImplCopyWith<$Res>
    implements $UserRatingCopyWith<$Res> {
  factory _$$UserRatingImplCopyWith(
          _$UserRatingImpl value, $Res Function(_$UserRatingImpl) then) =
      __$$UserRatingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'rating_as_user') double ratingAsUser,
      @JsonKey(name: 'rating_as_driver') double ratingAsDriver});
}

/// @nodoc
class __$$UserRatingImplCopyWithImpl<$Res>
    extends _$UserRatingCopyWithImpl<$Res, _$UserRatingImpl>
    implements _$$UserRatingImplCopyWith<$Res> {
  __$$UserRatingImplCopyWithImpl(
      _$UserRatingImpl _value, $Res Function(_$UserRatingImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserRating
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ratingAsUser = null,
    Object? ratingAsDriver = null,
  }) {
    return _then(_$UserRatingImpl(
      ratingAsUser: null == ratingAsUser
          ? _value.ratingAsUser
          : ratingAsUser // ignore: cast_nullable_to_non_nullable
              as double,
      ratingAsDriver: null == ratingAsDriver
          ? _value.ratingAsDriver
          : ratingAsDriver // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserRatingImpl implements _UserRating {
  const _$UserRatingImpl(
      {@JsonKey(name: 'rating_as_user') required this.ratingAsUser,
      @JsonKey(name: 'rating_as_driver') required this.ratingAsDriver});

  factory _$UserRatingImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserRatingImplFromJson(json);

  @override
  @JsonKey(name: 'rating_as_user')
  final double ratingAsUser;
  @override
  @JsonKey(name: 'rating_as_driver')
  final double ratingAsDriver;

  @override
  String toString() {
    return 'UserRating(ratingAsUser: $ratingAsUser, ratingAsDriver: $ratingAsDriver)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserRatingImpl &&
            (identical(other.ratingAsUser, ratingAsUser) ||
                other.ratingAsUser == ratingAsUser) &&
            (identical(other.ratingAsDriver, ratingAsDriver) ||
                other.ratingAsDriver == ratingAsDriver));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ratingAsUser, ratingAsDriver);

  /// Create a copy of UserRating
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserRatingImplCopyWith<_$UserRatingImpl> get copyWith =>
      __$$UserRatingImplCopyWithImpl<_$UserRatingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserRatingImplToJson(
      this,
    );
  }
}

abstract class _UserRating implements UserRating {
  const factory _UserRating(
      {@JsonKey(name: 'rating_as_user') required final double ratingAsUser,
      @JsonKey(name: 'rating_as_driver')
      required final double ratingAsDriver}) = _$UserRatingImpl;

  factory _UserRating.fromJson(Map<String, dynamic> json) =
      _$UserRatingImpl.fromJson;

  @override
  @JsonKey(name: 'rating_as_user')
  double get ratingAsUser;
  @override
  @JsonKey(name: 'rating_as_driver')
  double get ratingAsDriver;

  /// Create a copy of UserRating
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserRatingImplCopyWith<_$UserRatingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
