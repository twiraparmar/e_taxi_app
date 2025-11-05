// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/autocomplete_place_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AutocompletePlaceResponse _$AutocompletePlaceResponseFromJson(
    Map<String, dynamic> json) {
  return _AutocompletePlaceResponse.fromJson(json);
}

/// @nodoc
mixin _$AutocompletePlaceResponse {
  List<PlacePrediction> get predictions => throw _privateConstructorUsedError;

  /// Serializes this AutocompletePlaceResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AutocompletePlaceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AutocompletePlaceResponseCopyWith<AutocompletePlaceResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AutocompletePlaceResponseCopyWith<$Res> {
  factory $AutocompletePlaceResponseCopyWith(AutocompletePlaceResponse value,
          $Res Function(AutocompletePlaceResponse) then) =
      _$AutocompletePlaceResponseCopyWithImpl<$Res, AutocompletePlaceResponse>;
  @useResult
  $Res call({List<PlacePrediction> predictions});
}

/// @nodoc
class _$AutocompletePlaceResponseCopyWithImpl<$Res,
        $Val extends AutocompletePlaceResponse>
    implements $AutocompletePlaceResponseCopyWith<$Res> {
  _$AutocompletePlaceResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AutocompletePlaceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? predictions = null,
  }) {
    return _then(_value.copyWith(
      predictions: null == predictions
          ? _value.predictions
          : predictions // ignore: cast_nullable_to_non_nullable
              as List<PlacePrediction>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AutocompletePlaceResponseImplCopyWith<$Res>
    implements $AutocompletePlaceResponseCopyWith<$Res> {
  factory _$$AutocompletePlaceResponseImplCopyWith(
          _$AutocompletePlaceResponseImpl value,
          $Res Function(_$AutocompletePlaceResponseImpl) then) =
      __$$AutocompletePlaceResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<PlacePrediction> predictions});
}

/// @nodoc
class __$$AutocompletePlaceResponseImplCopyWithImpl<$Res>
    extends _$AutocompletePlaceResponseCopyWithImpl<$Res,
        _$AutocompletePlaceResponseImpl>
    implements _$$AutocompletePlaceResponseImplCopyWith<$Res> {
  __$$AutocompletePlaceResponseImplCopyWithImpl(
      _$AutocompletePlaceResponseImpl _value,
      $Res Function(_$AutocompletePlaceResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of AutocompletePlaceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? predictions = null,
  }) {
    return _then(_$AutocompletePlaceResponseImpl(
      predictions: null == predictions
          ? _value._predictions
          : predictions // ignore: cast_nullable_to_non_nullable
              as List<PlacePrediction>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AutocompletePlaceResponseImpl implements _AutocompletePlaceResponse {
  const _$AutocompletePlaceResponseImpl(
      {required final List<PlacePrediction> predictions})
      : _predictions = predictions;

  factory _$AutocompletePlaceResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AutocompletePlaceResponseImplFromJson(json);

  final List<PlacePrediction> _predictions;
  @override
  List<PlacePrediction> get predictions {
    if (_predictions is EqualUnmodifiableListView) return _predictions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_predictions);
  }

  @override
  String toString() {
    return 'AutocompletePlaceResponse(predictions: $predictions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AutocompletePlaceResponseImpl &&
            const DeepCollectionEquality()
                .equals(other._predictions, _predictions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_predictions));

  /// Create a copy of AutocompletePlaceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AutocompletePlaceResponseImplCopyWith<_$AutocompletePlaceResponseImpl>
      get copyWith => __$$AutocompletePlaceResponseImplCopyWithImpl<
          _$AutocompletePlaceResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AutocompletePlaceResponseImplToJson(
      this,
    );
  }
}

abstract class _AutocompletePlaceResponse implements AutocompletePlaceResponse {
  const factory _AutocompletePlaceResponse(
          {required final List<PlacePrediction> predictions}) =
      _$AutocompletePlaceResponseImpl;

  factory _AutocompletePlaceResponse.fromJson(Map<String, dynamic> json) =
      _$AutocompletePlaceResponseImpl.fromJson;

  @override
  List<PlacePrediction> get predictions;

  /// Create a copy of AutocompletePlaceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AutocompletePlaceResponseImplCopyWith<_$AutocompletePlaceResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PlacePrediction _$PlacePredictionFromJson(Map<String, dynamic> json) {
  return _PlacePrediction.fromJson(json);
}

/// @nodoc
mixin _$PlacePrediction {
  String get id => throw _privateConstructorUsedError;
  String get formattedAddress => throw _privateConstructorUsedError;
  Location get location => throw _privateConstructorUsedError;
  DisplayName get displayName => throw _privateConstructorUsedError;
  PlusCode? get plusCode => throw _privateConstructorUsedError;

  /// Serializes this PlacePrediction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlacePredictionCopyWith<PlacePrediction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlacePredictionCopyWith<$Res> {
  factory $PlacePredictionCopyWith(
          PlacePrediction value, $Res Function(PlacePrediction) then) =
      _$PlacePredictionCopyWithImpl<$Res, PlacePrediction>;
  @useResult
  $Res call(
      {String id,
      String formattedAddress,
      Location location,
      DisplayName displayName,
      PlusCode? plusCode});

  $LocationCopyWith<$Res> get location;
  $DisplayNameCopyWith<$Res> get displayName;
  $PlusCodeCopyWith<$Res>? get plusCode;
}

/// @nodoc
class _$PlacePredictionCopyWithImpl<$Res, $Val extends PlacePrediction>
    implements $PlacePredictionCopyWith<$Res> {
  _$PlacePredictionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? formattedAddress = null,
    Object? location = null,
    Object? displayName = null,
    Object? plusCode = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      formattedAddress: null == formattedAddress
          ? _value.formattedAddress
          : formattedAddress // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as Location,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as DisplayName,
      plusCode: freezed == plusCode
          ? _value.plusCode
          : plusCode // ignore: cast_nullable_to_non_nullable
              as PlusCode?,
    ) as $Val);
  }

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res> get location {
    return $LocationCopyWith<$Res>(_value.location, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DisplayNameCopyWith<$Res> get displayName {
    return $DisplayNameCopyWith<$Res>(_value.displayName, (value) {
      return _then(_value.copyWith(displayName: value) as $Val);
    });
  }

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlusCodeCopyWith<$Res>? get plusCode {
    if (_value.plusCode == null) {
      return null;
    }

    return $PlusCodeCopyWith<$Res>(_value.plusCode!, (value) {
      return _then(_value.copyWith(plusCode: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PlacePredictionImplCopyWith<$Res>
    implements $PlacePredictionCopyWith<$Res> {
  factory _$$PlacePredictionImplCopyWith(_$PlacePredictionImpl value,
          $Res Function(_$PlacePredictionImpl) then) =
      __$$PlacePredictionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String formattedAddress,
      Location location,
      DisplayName displayName,
      PlusCode? plusCode});

  @override
  $LocationCopyWith<$Res> get location;
  @override
  $DisplayNameCopyWith<$Res> get displayName;
  @override
  $PlusCodeCopyWith<$Res>? get plusCode;
}

/// @nodoc
class __$$PlacePredictionImplCopyWithImpl<$Res>
    extends _$PlacePredictionCopyWithImpl<$Res, _$PlacePredictionImpl>
    implements _$$PlacePredictionImplCopyWith<$Res> {
  __$$PlacePredictionImplCopyWithImpl(
      _$PlacePredictionImpl _value, $Res Function(_$PlacePredictionImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? formattedAddress = null,
    Object? location = null,
    Object? displayName = null,
    Object? plusCode = freezed,
  }) {
    return _then(_$PlacePredictionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      formattedAddress: null == formattedAddress
          ? _value.formattedAddress
          : formattedAddress // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as Location,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as DisplayName,
      plusCode: freezed == plusCode
          ? _value.plusCode
          : plusCode // ignore: cast_nullable_to_non_nullable
              as PlusCode?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlacePredictionImpl implements _PlacePrediction {
  const _$PlacePredictionImpl(
      {required this.id,
      required this.formattedAddress,
      required this.location,
      required this.displayName,
      this.plusCode});

  factory _$PlacePredictionImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlacePredictionImplFromJson(json);

  @override
  final String id;
  @override
  final String formattedAddress;
  @override
  final Location location;
  @override
  final DisplayName displayName;
  @override
  final PlusCode? plusCode;

  @override
  String toString() {
    return 'PlacePrediction(id: $id, formattedAddress: $formattedAddress, location: $location, displayName: $displayName, plusCode: $plusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlacePredictionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.formattedAddress, formattedAddress) ||
                other.formattedAddress == formattedAddress) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.plusCode, plusCode) ||
                other.plusCode == plusCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, formattedAddress, location, displayName, plusCode);

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlacePredictionImplCopyWith<_$PlacePredictionImpl> get copyWith =>
      __$$PlacePredictionImplCopyWithImpl<_$PlacePredictionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlacePredictionImplToJson(
      this,
    );
  }
}

abstract class _PlacePrediction implements PlacePrediction {
  const factory _PlacePrediction(
      {required final String id,
      required final String formattedAddress,
      required final Location location,
      required final DisplayName displayName,
      final PlusCode? plusCode}) = _$PlacePredictionImpl;

  factory _PlacePrediction.fromJson(Map<String, dynamic> json) =
      _$PlacePredictionImpl.fromJson;

  @override
  String get id;
  @override
  String get formattedAddress;
  @override
  Location get location;
  @override
  DisplayName get displayName;
  @override
  PlusCode? get plusCode;

  /// Create a copy of PlacePrediction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlacePredictionImplCopyWith<_$PlacePredictionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DisplayName _$DisplayNameFromJson(Map<String, dynamic> json) {
  return _DisplayName.fromJson(json);
}

/// @nodoc
mixin _$DisplayName {
  String get text => throw _privateConstructorUsedError;
  String get languageCode => throw _privateConstructorUsedError;

  /// Serializes this DisplayName to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DisplayName
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DisplayNameCopyWith<DisplayName> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DisplayNameCopyWith<$Res> {
  factory $DisplayNameCopyWith(
          DisplayName value, $Res Function(DisplayName) then) =
      _$DisplayNameCopyWithImpl<$Res, DisplayName>;
  @useResult
  $Res call({String text, String languageCode});
}

/// @nodoc
class _$DisplayNameCopyWithImpl<$Res, $Val extends DisplayName>
    implements $DisplayNameCopyWith<$Res> {
  _$DisplayNameCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DisplayName
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? languageCode = null,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      languageCode: null == languageCode
          ? _value.languageCode
          : languageCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DisplayNameImplCopyWith<$Res>
    implements $DisplayNameCopyWith<$Res> {
  factory _$$DisplayNameImplCopyWith(
          _$DisplayNameImpl value, $Res Function(_$DisplayNameImpl) then) =
      __$$DisplayNameImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, String languageCode});
}

/// @nodoc
class __$$DisplayNameImplCopyWithImpl<$Res>
    extends _$DisplayNameCopyWithImpl<$Res, _$DisplayNameImpl>
    implements _$$DisplayNameImplCopyWith<$Res> {
  __$$DisplayNameImplCopyWithImpl(
      _$DisplayNameImpl _value, $Res Function(_$DisplayNameImpl) _then)
      : super(_value, _then);

  /// Create a copy of DisplayName
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? languageCode = null,
  }) {
    return _then(_$DisplayNameImpl(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      languageCode: null == languageCode
          ? _value.languageCode
          : languageCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DisplayNameImpl implements _DisplayName {
  const _$DisplayNameImpl({required this.text, required this.languageCode});

  factory _$DisplayNameImpl.fromJson(Map<String, dynamic> json) =>
      _$$DisplayNameImplFromJson(json);

  @override
  final String text;
  @override
  final String languageCode;

  @override
  String toString() {
    return 'DisplayName(text: $text, languageCode: $languageCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DisplayNameImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.languageCode, languageCode) ||
                other.languageCode == languageCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, languageCode);

  /// Create a copy of DisplayName
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DisplayNameImplCopyWith<_$DisplayNameImpl> get copyWith =>
      __$$DisplayNameImplCopyWithImpl<_$DisplayNameImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DisplayNameImplToJson(
      this,
    );
  }
}

abstract class _DisplayName implements DisplayName {
  const factory _DisplayName(
      {required final String text,
      required final String languageCode}) = _$DisplayNameImpl;

  factory _DisplayName.fromJson(Map<String, dynamic> json) =
      _$DisplayNameImpl.fromJson;

  @override
  String get text;
  @override
  String get languageCode;

  /// Create a copy of DisplayName
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DisplayNameImplCopyWith<_$DisplayNameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PlusCode _$PlusCodeFromJson(Map<String, dynamic> json) {
  return _PlusCode.fromJson(json);
}

/// @nodoc
mixin _$PlusCode {
  String get globalCode => throw _privateConstructorUsedError;
  String get compoundCode => throw _privateConstructorUsedError;

  /// Serializes this PlusCode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlusCode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlusCodeCopyWith<PlusCode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlusCodeCopyWith<$Res> {
  factory $PlusCodeCopyWith(PlusCode value, $Res Function(PlusCode) then) =
      _$PlusCodeCopyWithImpl<$Res, PlusCode>;
  @useResult
  $Res call({String globalCode, String compoundCode});
}

/// @nodoc
class _$PlusCodeCopyWithImpl<$Res, $Val extends PlusCode>
    implements $PlusCodeCopyWith<$Res> {
  _$PlusCodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlusCode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? globalCode = null,
    Object? compoundCode = null,
  }) {
    return _then(_value.copyWith(
      globalCode: null == globalCode
          ? _value.globalCode
          : globalCode // ignore: cast_nullable_to_non_nullable
              as String,
      compoundCode: null == compoundCode
          ? _value.compoundCode
          : compoundCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlusCodeImplCopyWith<$Res>
    implements $PlusCodeCopyWith<$Res> {
  factory _$$PlusCodeImplCopyWith(
          _$PlusCodeImpl value, $Res Function(_$PlusCodeImpl) then) =
      __$$PlusCodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String globalCode, String compoundCode});
}

/// @nodoc
class __$$PlusCodeImplCopyWithImpl<$Res>
    extends _$PlusCodeCopyWithImpl<$Res, _$PlusCodeImpl>
    implements _$$PlusCodeImplCopyWith<$Res> {
  __$$PlusCodeImplCopyWithImpl(
      _$PlusCodeImpl _value, $Res Function(_$PlusCodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlusCode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? globalCode = null,
    Object? compoundCode = null,
  }) {
    return _then(_$PlusCodeImpl(
      globalCode: null == globalCode
          ? _value.globalCode
          : globalCode // ignore: cast_nullable_to_non_nullable
              as String,
      compoundCode: null == compoundCode
          ? _value.compoundCode
          : compoundCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlusCodeImpl implements _PlusCode {
  const _$PlusCodeImpl({required this.globalCode, required this.compoundCode});

  factory _$PlusCodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlusCodeImplFromJson(json);

  @override
  final String globalCode;
  @override
  final String compoundCode;

  @override
  String toString() {
    return 'PlusCode(globalCode: $globalCode, compoundCode: $compoundCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlusCodeImpl &&
            (identical(other.globalCode, globalCode) ||
                other.globalCode == globalCode) &&
            (identical(other.compoundCode, compoundCode) ||
                other.compoundCode == compoundCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, globalCode, compoundCode);

  /// Create a copy of PlusCode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlusCodeImplCopyWith<_$PlusCodeImpl> get copyWith =>
      __$$PlusCodeImplCopyWithImpl<_$PlusCodeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlusCodeImplToJson(
      this,
    );
  }
}

abstract class _PlusCode implements PlusCode {
  const factory _PlusCode(
      {required final String globalCode,
      required final String compoundCode}) = _$PlusCodeImpl;

  factory _PlusCode.fromJson(Map<String, dynamic> json) =
      _$PlusCodeImpl.fromJson;

  @override
  String get globalCode;
  @override
  String get compoundCode;

  /// Create a copy of PlusCode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlusCodeImplCopyWith<_$PlusCodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
