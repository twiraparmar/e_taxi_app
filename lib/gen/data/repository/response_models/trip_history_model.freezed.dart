// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/trip_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TripHistoryResponse _$TripHistoryResponseFromJson(Map<String, dynamic> json) {
  return _TripHistoryResponse.fromJson(json);
}

/// @nodoc
mixin _$TripHistoryResponse {
  List<ServiceRequest> get data => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_page')
  int get currentPage => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_page')
  int get lastPage => throw _privateConstructorUsedError;

  /// Serializes this TripHistoryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TripHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TripHistoryResponseCopyWith<TripHistoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TripHistoryResponseCopyWith<$Res> {
  factory $TripHistoryResponseCopyWith(
          TripHistoryResponse value, $Res Function(TripHistoryResponse) then) =
      _$TripHistoryResponseCopyWithImpl<$Res, TripHistoryResponse>;
  @useResult
  $Res call(
      {List<ServiceRequest> data,
      @JsonKey(name: 'current_page') int currentPage,
      @JsonKey(name: 'last_page') int lastPage});
}

/// @nodoc
class _$TripHistoryResponseCopyWithImpl<$Res, $Val extends TripHistoryResponse>
    implements $TripHistoryResponseCopyWith<$Res> {
  _$TripHistoryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TripHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? currentPage = null,
    Object? lastPage = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ServiceRequest>,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TripHistoryResponseImplCopyWith<$Res>
    implements $TripHistoryResponseCopyWith<$Res> {
  factory _$$TripHistoryResponseImplCopyWith(_$TripHistoryResponseImpl value,
          $Res Function(_$TripHistoryResponseImpl) then) =
      __$$TripHistoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ServiceRequest> data,
      @JsonKey(name: 'current_page') int currentPage,
      @JsonKey(name: 'last_page') int lastPage});
}

/// @nodoc
class __$$TripHistoryResponseImplCopyWithImpl<$Res>
    extends _$TripHistoryResponseCopyWithImpl<$Res, _$TripHistoryResponseImpl>
    implements _$$TripHistoryResponseImplCopyWith<$Res> {
  __$$TripHistoryResponseImplCopyWithImpl(_$TripHistoryResponseImpl _value,
      $Res Function(_$TripHistoryResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? currentPage = null,
    Object? lastPage = null,
  }) {
    return _then(_$TripHistoryResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ServiceRequest>,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TripHistoryResponseImpl implements _TripHistoryResponse {
  const _$TripHistoryResponseImpl(
      {required final List<ServiceRequest> data,
      @JsonKey(name: 'current_page') required this.currentPage,
      @JsonKey(name: 'last_page') required this.lastPage})
      : _data = data;

  factory _$TripHistoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TripHistoryResponseImplFromJson(json);

  final List<ServiceRequest> _data;
  @override
  List<ServiceRequest> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey(name: 'current_page')
  final int currentPage;
  @override
  @JsonKey(name: 'last_page')
  final int lastPage;

  @override
  String toString() {
    return 'TripHistoryResponse(data: $data, currentPage: $currentPage, lastPage: $lastPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripHistoryResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_data), currentPage, lastPage);

  /// Create a copy of TripHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripHistoryResponseImplCopyWith<_$TripHistoryResponseImpl> get copyWith =>
      __$$TripHistoryResponseImplCopyWithImpl<_$TripHistoryResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TripHistoryResponseImplToJson(
      this,
    );
  }
}

abstract class _TripHistoryResponse implements TripHistoryResponse {
  const factory _TripHistoryResponse(
          {required final List<ServiceRequest> data,
          @JsonKey(name: 'current_page') required final int currentPage,
          @JsonKey(name: 'last_page') required final int lastPage}) =
      _$TripHistoryResponseImpl;

  factory _TripHistoryResponse.fromJson(Map<String, dynamic> json) =
      _$TripHistoryResponseImpl.fromJson;

  @override
  List<ServiceRequest> get data;
  @override
  @JsonKey(name: 'current_page')
  int get currentPage;
  @override
  @JsonKey(name: 'last_page')
  int get lastPage;

  /// Create a copy of TripHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripHistoryResponseImplCopyWith<_$TripHistoryResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
