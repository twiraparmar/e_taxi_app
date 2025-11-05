// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/firebase/models/cloud_service_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CloudServiceRequest _$CloudServiceRequestFromJson(Map<String, dynamic> json) {
  return _CloudServiceRequest.fromJson(json);
}

/// @nodoc
mixin _$CloudServiceRequest {
  int get requestId => throw _privateConstructorUsedError;
  int get code => throw _privateConstructorUsedError;
  double get pickupLatitude => throw _privateConstructorUsedError;
  double get pickupLongitude => throw _privateConstructorUsedError;
  String get pickupAddress => throw _privateConstructorUsedError;
  double? get dropoffLatitude => throw _privateConstructorUsedError;
  double? get dropoffLongitude => throw _privateConstructorUsedError;
  String? get dropoffAddress => throw _privateConstructorUsedError;
  String get serviceType => throw _privateConstructorUsedError;
  String get vehicleType => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  double get estimatedCost => throw _privateConstructorUsedError;
  int get createdAt => throw _privateConstructorUsedError;
  int get passengerCount => throw _privateConstructorUsedError;

  /// Serializes this CloudServiceRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CloudServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CloudServiceRequestCopyWith<CloudServiceRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CloudServiceRequestCopyWith<$Res> {
  factory $CloudServiceRequestCopyWith(
          CloudServiceRequest value, $Res Function(CloudServiceRequest) then) =
      _$CloudServiceRequestCopyWithImpl<$Res, CloudServiceRequest>;
  @useResult
  $Res call(
      {int requestId,
      int code,
      double pickupLatitude,
      double pickupLongitude,
      String pickupAddress,
      double? dropoffLatitude,
      double? dropoffLongitude,
      String? dropoffAddress,
      String serviceType,
      String vehicleType,
      String paymentMethod,
      double estimatedCost,
      int createdAt,
      int passengerCount});
}

/// @nodoc
class _$CloudServiceRequestCopyWithImpl<$Res, $Val extends CloudServiceRequest>
    implements $CloudServiceRequestCopyWith<$Res> {
  _$CloudServiceRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CloudServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? code = null,
    Object? pickupLatitude = null,
    Object? pickupLongitude = null,
    Object? pickupAddress = null,
    Object? dropoffLatitude = freezed,
    Object? dropoffLongitude = freezed,
    Object? dropoffAddress = freezed,
    Object? serviceType = null,
    Object? vehicleType = null,
    Object? paymentMethod = null,
    Object? estimatedCost = null,
    Object? createdAt = null,
    Object? passengerCount = null,
  }) {
    return _then(_value.copyWith(
      requestId: null == requestId
          ? _value.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
      pickupLatitude: null == pickupLatitude
          ? _value.pickupLatitude
          : pickupLatitude // ignore: cast_nullable_to_non_nullable
              as double,
      pickupLongitude: null == pickupLongitude
          ? _value.pickupLongitude
          : pickupLongitude // ignore: cast_nullable_to_non_nullable
              as double,
      pickupAddress: null == pickupAddress
          ? _value.pickupAddress
          : pickupAddress // ignore: cast_nullable_to_non_nullable
              as String,
      dropoffLatitude: freezed == dropoffLatitude
          ? _value.dropoffLatitude
          : dropoffLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropoffLongitude: freezed == dropoffLongitude
          ? _value.dropoffLongitude
          : dropoffLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropoffAddress: freezed == dropoffAddress
          ? _value.dropoffAddress
          : dropoffAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedCost: null == estimatedCost
          ? _value.estimatedCost
          : estimatedCost // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
      passengerCount: null == passengerCount
          ? _value.passengerCount
          : passengerCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CloudServiceRequestImplCopyWith<$Res>
    implements $CloudServiceRequestCopyWith<$Res> {
  factory _$$CloudServiceRequestImplCopyWith(_$CloudServiceRequestImpl value,
          $Res Function(_$CloudServiceRequestImpl) then) =
      __$$CloudServiceRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int requestId,
      int code,
      double pickupLatitude,
      double pickupLongitude,
      String pickupAddress,
      double? dropoffLatitude,
      double? dropoffLongitude,
      String? dropoffAddress,
      String serviceType,
      String vehicleType,
      String paymentMethod,
      double estimatedCost,
      int createdAt,
      int passengerCount});
}

/// @nodoc
class __$$CloudServiceRequestImplCopyWithImpl<$Res>
    extends _$CloudServiceRequestCopyWithImpl<$Res, _$CloudServiceRequestImpl>
    implements _$$CloudServiceRequestImplCopyWith<$Res> {
  __$$CloudServiceRequestImplCopyWithImpl(_$CloudServiceRequestImpl _value,
      $Res Function(_$CloudServiceRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CloudServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? code = null,
    Object? pickupLatitude = null,
    Object? pickupLongitude = null,
    Object? pickupAddress = null,
    Object? dropoffLatitude = freezed,
    Object? dropoffLongitude = freezed,
    Object? dropoffAddress = freezed,
    Object? serviceType = null,
    Object? vehicleType = null,
    Object? paymentMethod = null,
    Object? estimatedCost = null,
    Object? createdAt = null,
    Object? passengerCount = null,
  }) {
    return _then(_$CloudServiceRequestImpl(
      requestId: null == requestId
          ? _value.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
      pickupLatitude: null == pickupLatitude
          ? _value.pickupLatitude
          : pickupLatitude // ignore: cast_nullable_to_non_nullable
              as double,
      pickupLongitude: null == pickupLongitude
          ? _value.pickupLongitude
          : pickupLongitude // ignore: cast_nullable_to_non_nullable
              as double,
      pickupAddress: null == pickupAddress
          ? _value.pickupAddress
          : pickupAddress // ignore: cast_nullable_to_non_nullable
              as String,
      dropoffLatitude: freezed == dropoffLatitude
          ? _value.dropoffLatitude
          : dropoffLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropoffLongitude: freezed == dropoffLongitude
          ? _value.dropoffLongitude
          : dropoffLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropoffAddress: freezed == dropoffAddress
          ? _value.dropoffAddress
          : dropoffAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedCost: null == estimatedCost
          ? _value.estimatedCost
          : estimatedCost // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
      passengerCount: null == passengerCount
          ? _value.passengerCount
          : passengerCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CloudServiceRequestImpl implements _CloudServiceRequest {
  const _$CloudServiceRequestImpl(
      {required this.requestId,
      required this.code,
      required this.pickupLatitude,
      required this.pickupLongitude,
      required this.pickupAddress,
      this.dropoffLatitude,
      this.dropoffLongitude,
      this.dropoffAddress,
      required this.serviceType,
      required this.vehicleType,
      required this.paymentMethod,
      required this.estimatedCost,
      required this.createdAt,
      required this.passengerCount});

  factory _$CloudServiceRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CloudServiceRequestImplFromJson(json);

  @override
  final int requestId;
  @override
  final int code;
  @override
  final double pickupLatitude;
  @override
  final double pickupLongitude;
  @override
  final String pickupAddress;
  @override
  final double? dropoffLatitude;
  @override
  final double? dropoffLongitude;
  @override
  final String? dropoffAddress;
  @override
  final String serviceType;
  @override
  final String vehicleType;
  @override
  final String paymentMethod;
  @override
  final double estimatedCost;
  @override
  final int createdAt;
  @override
  final int passengerCount;

  @override
  String toString() {
    return 'CloudServiceRequest(requestId: $requestId, code: $code, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, pickupAddress: $pickupAddress, dropoffLatitude: $dropoffLatitude, dropoffLongitude: $dropoffLongitude, dropoffAddress: $dropoffAddress, serviceType: $serviceType, vehicleType: $vehicleType, paymentMethod: $paymentMethod, estimatedCost: $estimatedCost, createdAt: $createdAt, passengerCount: $passengerCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CloudServiceRequestImpl &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.pickupLatitude, pickupLatitude) ||
                other.pickupLatitude == pickupLatitude) &&
            (identical(other.pickupLongitude, pickupLongitude) ||
                other.pickupLongitude == pickupLongitude) &&
            (identical(other.pickupAddress, pickupAddress) ||
                other.pickupAddress == pickupAddress) &&
            (identical(other.dropoffLatitude, dropoffLatitude) ||
                other.dropoffLatitude == dropoffLatitude) &&
            (identical(other.dropoffLongitude, dropoffLongitude) ||
                other.dropoffLongitude == dropoffLongitude) &&
            (identical(other.dropoffAddress, dropoffAddress) ||
                other.dropoffAddress == dropoffAddress) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.estimatedCost, estimatedCost) ||
                other.estimatedCost == estimatedCost) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.passengerCount, passengerCount) ||
                other.passengerCount == passengerCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      requestId,
      code,
      pickupLatitude,
      pickupLongitude,
      pickupAddress,
      dropoffLatitude,
      dropoffLongitude,
      dropoffAddress,
      serviceType,
      vehicleType,
      paymentMethod,
      estimatedCost,
      createdAt,
      passengerCount);

  /// Create a copy of CloudServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CloudServiceRequestImplCopyWith<_$CloudServiceRequestImpl> get copyWith =>
      __$$CloudServiceRequestImplCopyWithImpl<_$CloudServiceRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CloudServiceRequestImplToJson(
      this,
    );
  }
}

abstract class _CloudServiceRequest implements CloudServiceRequest {
  const factory _CloudServiceRequest(
      {required final int requestId,
      required final int code,
      required final double pickupLatitude,
      required final double pickupLongitude,
      required final String pickupAddress,
      final double? dropoffLatitude,
      final double? dropoffLongitude,
      final String? dropoffAddress,
      required final String serviceType,
      required final String vehicleType,
      required final String paymentMethod,
      required final double estimatedCost,
      required final int createdAt,
      required final int passengerCount}) = _$CloudServiceRequestImpl;

  factory _CloudServiceRequest.fromJson(Map<String, dynamic> json) =
      _$CloudServiceRequestImpl.fromJson;

  @override
  int get requestId;
  @override
  int get code;
  @override
  double get pickupLatitude;
  @override
  double get pickupLongitude;
  @override
  String get pickupAddress;
  @override
  double? get dropoffLatitude;
  @override
  double? get dropoffLongitude;
  @override
  String? get dropoffAddress;
  @override
  String get serviceType;
  @override
  String get vehicleType;
  @override
  String get paymentMethod;
  @override
  double get estimatedCost;
  @override
  int get createdAt;
  @override
  int get passengerCount;

  /// Create a copy of CloudServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CloudServiceRequestImplCopyWith<_$CloudServiceRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
