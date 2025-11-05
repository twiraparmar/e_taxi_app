// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/repository/response_models/service_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ServiceRequest _$ServiceRequestFromJson(Map<String, dynamic> json) {
  return _ServiceRequest.fromJson(json);
}

/// @nodoc
mixin _$ServiceRequest {
  int get id => throw _privateConstructorUsedError;
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_latitude')
  double get pickupLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_longitude')
  double get pickupLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_address')
  String get pickupAddress => throw _privateConstructorUsedError;
  @JsonKey(name: 'dropoff_latitude')
  double? get dropOffLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'dropoff_longitude')
  double? get dropOffLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'dropoff_address')
  String? get dropOffAddress => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_type')
  String get serviceType => throw _privateConstructorUsedError;
  @JsonKey(name: 'request_type')
  String get requestType => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_cost')
  double get totalCost => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_method')
  String get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'customer_name')
  String? get customerName => throw _privateConstructorUsedError;
  @JsonKey(name: 'driver_name')
  String? get driverName => throw _privateConstructorUsedError;
  @JsonKey(name: 'customer_photo')
  String? get customerPhoto => throw _privateConstructorUsedError;
  @JsonKey(name: 'driver_photo')
  String? get driverPhoto => throw _privateConstructorUsedError;
  @JsonKey(name: 'passenger_count')
  int get passengerCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ServiceRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceRequestCopyWith<ServiceRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceRequestCopyWith<$Res> {
  factory $ServiceRequestCopyWith(
          ServiceRequest value, $Res Function(ServiceRequest) then) =
      _$ServiceRequestCopyWithImpl<$Res, ServiceRequest>;
  @useResult
  $Res call(
      {int id,
      int code,
      String status,
      @JsonKey(name: 'pickup_latitude') double pickupLatitude,
      @JsonKey(name: 'pickup_longitude') double pickupLongitude,
      @JsonKey(name: 'pickup_address') String pickupAddress,
      @JsonKey(name: 'dropoff_latitude') double? dropOffLatitude,
      @JsonKey(name: 'dropoff_longitude') double? dropOffLongitude,
      @JsonKey(name: 'dropoff_address') String? dropOffAddress,
      @JsonKey(name: 'service_type') String serviceType,
      @JsonKey(name: 'request_type') String requestType,
      @JsonKey(name: 'total_cost') double totalCost,
      @JsonKey(name: 'payment_method') String paymentMethod,
      @JsonKey(name: 'customer_name') String? customerName,
      @JsonKey(name: 'driver_name') String? driverName,
      @JsonKey(name: 'customer_photo') String? customerPhoto,
      @JsonKey(name: 'driver_photo') String? driverPhoto,
      @JsonKey(name: 'passenger_count') int passengerCount,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt});
}

/// @nodoc
class _$ServiceRequestCopyWithImpl<$Res, $Val extends ServiceRequest>
    implements $ServiceRequestCopyWith<$Res> {
  _$ServiceRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? status = null,
    Object? pickupLatitude = null,
    Object? pickupLongitude = null,
    Object? pickupAddress = null,
    Object? dropOffLatitude = freezed,
    Object? dropOffLongitude = freezed,
    Object? dropOffAddress = freezed,
    Object? serviceType = null,
    Object? requestType = null,
    Object? totalCost = null,
    Object? paymentMethod = null,
    Object? customerName = freezed,
    Object? driverName = freezed,
    Object? customerPhoto = freezed,
    Object? driverPhoto = freezed,
    Object? passengerCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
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
      dropOffLatitude: freezed == dropOffLatitude
          ? _value.dropOffLatitude
          : dropOffLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropOffLongitude: freezed == dropOffLongitude
          ? _value.dropOffLongitude
          : dropOffLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropOffAddress: freezed == dropOffAddress
          ? _value.dropOffAddress
          : dropOffAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      requestType: null == requestType
          ? _value.requestType
          : requestType // ignore: cast_nullable_to_non_nullable
              as String,
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: freezed == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerPhoto: freezed == customerPhoto
          ? _value.customerPhoto
          : customerPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      driverPhoto: freezed == driverPhoto
          ? _value.driverPhoto
          : driverPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      passengerCount: null == passengerCount
          ? _value.passengerCount
          : passengerCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ServiceRequestImplCopyWith<$Res>
    implements $ServiceRequestCopyWith<$Res> {
  factory _$$ServiceRequestImplCopyWith(_$ServiceRequestImpl value,
          $Res Function(_$ServiceRequestImpl) then) =
      __$$ServiceRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int code,
      String status,
      @JsonKey(name: 'pickup_latitude') double pickupLatitude,
      @JsonKey(name: 'pickup_longitude') double pickupLongitude,
      @JsonKey(name: 'pickup_address') String pickupAddress,
      @JsonKey(name: 'dropoff_latitude') double? dropOffLatitude,
      @JsonKey(name: 'dropoff_longitude') double? dropOffLongitude,
      @JsonKey(name: 'dropoff_address') String? dropOffAddress,
      @JsonKey(name: 'service_type') String serviceType,
      @JsonKey(name: 'request_type') String requestType,
      @JsonKey(name: 'total_cost') double totalCost,
      @JsonKey(name: 'payment_method') String paymentMethod,
      @JsonKey(name: 'customer_name') String? customerName,
      @JsonKey(name: 'driver_name') String? driverName,
      @JsonKey(name: 'customer_photo') String? customerPhoto,
      @JsonKey(name: 'driver_photo') String? driverPhoto,
      @JsonKey(name: 'passenger_count') int passengerCount,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt});
}

/// @nodoc
class __$$ServiceRequestImplCopyWithImpl<$Res>
    extends _$ServiceRequestCopyWithImpl<$Res, _$ServiceRequestImpl>
    implements _$$ServiceRequestImplCopyWith<$Res> {
  __$$ServiceRequestImplCopyWithImpl(
      _$ServiceRequestImpl _value, $Res Function(_$ServiceRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? status = null,
    Object? pickupLatitude = null,
    Object? pickupLongitude = null,
    Object? pickupAddress = null,
    Object? dropOffLatitude = freezed,
    Object? dropOffLongitude = freezed,
    Object? dropOffAddress = freezed,
    Object? serviceType = null,
    Object? requestType = null,
    Object? totalCost = null,
    Object? paymentMethod = null,
    Object? customerName = freezed,
    Object? driverName = freezed,
    Object? customerPhoto = freezed,
    Object? driverPhoto = freezed,
    Object? passengerCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$ServiceRequestImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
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
      dropOffLatitude: freezed == dropOffLatitude
          ? _value.dropOffLatitude
          : dropOffLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropOffLongitude: freezed == dropOffLongitude
          ? _value.dropOffLongitude
          : dropOffLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      dropOffAddress: freezed == dropOffAddress
          ? _value.dropOffAddress
          : dropOffAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      requestType: null == requestType
          ? _value.requestType
          : requestType // ignore: cast_nullable_to_non_nullable
              as String,
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: freezed == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerPhoto: freezed == customerPhoto
          ? _value.customerPhoto
          : customerPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      driverPhoto: freezed == driverPhoto
          ? _value.driverPhoto
          : driverPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      passengerCount: null == passengerCount
          ? _value.passengerCount
          : passengerCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceRequestImpl implements _ServiceRequest {
  const _$ServiceRequestImpl(
      {required this.id,
      required this.code,
      required this.status,
      @JsonKey(name: 'pickup_latitude') required this.pickupLatitude,
      @JsonKey(name: 'pickup_longitude') required this.pickupLongitude,
      @JsonKey(name: 'pickup_address') required this.pickupAddress,
      @JsonKey(name: 'dropoff_latitude') required this.dropOffLatitude,
      @JsonKey(name: 'dropoff_longitude') required this.dropOffLongitude,
      @JsonKey(name: 'dropoff_address') required this.dropOffAddress,
      @JsonKey(name: 'service_type') required this.serviceType,
      @JsonKey(name: 'request_type') required this.requestType,
      @JsonKey(name: 'total_cost') required this.totalCost,
      @JsonKey(name: 'payment_method') required this.paymentMethod,
      @JsonKey(name: 'customer_name') required this.customerName,
      @JsonKey(name: 'driver_name') required this.driverName,
      @JsonKey(name: 'customer_photo') required this.customerPhoto,
      @JsonKey(name: 'driver_photo') required this.driverPhoto,
      @JsonKey(name: 'passenger_count') required this.passengerCount,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$ServiceRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceRequestImplFromJson(json);

  @override
  final int id;
  @override
  final int code;
  @override
  final String status;
  @override
  @JsonKey(name: 'pickup_latitude')
  final double pickupLatitude;
  @override
  @JsonKey(name: 'pickup_longitude')
  final double pickupLongitude;
  @override
  @JsonKey(name: 'pickup_address')
  final String pickupAddress;
  @override
  @JsonKey(name: 'dropoff_latitude')
  final double? dropOffLatitude;
  @override
  @JsonKey(name: 'dropoff_longitude')
  final double? dropOffLongitude;
  @override
  @JsonKey(name: 'dropoff_address')
  final String? dropOffAddress;
  @override
  @JsonKey(name: 'service_type')
  final String serviceType;
  @override
  @JsonKey(name: 'request_type')
  final String requestType;
  @override
  @JsonKey(name: 'total_cost')
  final double totalCost;
  @override
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @override
  @JsonKey(name: 'customer_name')
  final String? customerName;
  @override
  @JsonKey(name: 'driver_name')
  final String? driverName;
  @override
  @JsonKey(name: 'customer_photo')
  final String? customerPhoto;
  @override
  @JsonKey(name: 'driver_photo')
  final String? driverPhoto;
  @override
  @JsonKey(name: 'passenger_count')
  final int passengerCount;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @override
  String toString() {
    return 'ServiceRequest(id: $id, code: $code, status: $status, pickupLatitude: $pickupLatitude, pickupLongitude: $pickupLongitude, pickupAddress: $pickupAddress, dropOffLatitude: $dropOffLatitude, dropOffLongitude: $dropOffLongitude, dropOffAddress: $dropOffAddress, serviceType: $serviceType, requestType: $requestType, totalCost: $totalCost, paymentMethod: $paymentMethod, customerName: $customerName, driverName: $driverName, customerPhoto: $customerPhoto, driverPhoto: $driverPhoto, passengerCount: $passengerCount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceRequestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.pickupLatitude, pickupLatitude) ||
                other.pickupLatitude == pickupLatitude) &&
            (identical(other.pickupLongitude, pickupLongitude) ||
                other.pickupLongitude == pickupLongitude) &&
            (identical(other.pickupAddress, pickupAddress) ||
                other.pickupAddress == pickupAddress) &&
            (identical(other.dropOffLatitude, dropOffLatitude) ||
                other.dropOffLatitude == dropOffLatitude) &&
            (identical(other.dropOffLongitude, dropOffLongitude) ||
                other.dropOffLongitude == dropOffLongitude) &&
            (identical(other.dropOffAddress, dropOffAddress) ||
                other.dropOffAddress == dropOffAddress) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.requestType, requestType) ||
                other.requestType == requestType) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.customerPhoto, customerPhoto) ||
                other.customerPhoto == customerPhoto) &&
            (identical(other.driverPhoto, driverPhoto) ||
                other.driverPhoto == driverPhoto) &&
            (identical(other.passengerCount, passengerCount) ||
                other.passengerCount == passengerCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        code,
        status,
        pickupLatitude,
        pickupLongitude,
        pickupAddress,
        dropOffLatitude,
        dropOffLongitude,
        dropOffAddress,
        serviceType,
        requestType,
        totalCost,
        paymentMethod,
        customerName,
        driverName,
        customerPhoto,
        driverPhoto,
        passengerCount,
        createdAt,
        updatedAt
      ]);

  /// Create a copy of ServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceRequestImplCopyWith<_$ServiceRequestImpl> get copyWith =>
      __$$ServiceRequestImplCopyWithImpl<_$ServiceRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceRequestImplToJson(
      this,
    );
  }
}

abstract class _ServiceRequest implements ServiceRequest {
  const factory _ServiceRequest(
      {required final int id,
      required final int code,
      required final String status,
      @JsonKey(name: 'pickup_latitude') required final double pickupLatitude,
      @JsonKey(name: 'pickup_longitude') required final double pickupLongitude,
      @JsonKey(name: 'pickup_address') required final String pickupAddress,
      @JsonKey(name: 'dropoff_latitude') required final double? dropOffLatitude,
      @JsonKey(name: 'dropoff_longitude')
      required final double? dropOffLongitude,
      @JsonKey(name: 'dropoff_address') required final String? dropOffAddress,
      @JsonKey(name: 'service_type') required final String serviceType,
      @JsonKey(name: 'request_type') required final String requestType,
      @JsonKey(name: 'total_cost') required final double totalCost,
      @JsonKey(name: 'payment_method') required final String paymentMethod,
      @JsonKey(name: 'customer_name') required final String? customerName,
      @JsonKey(name: 'driver_name') required final String? driverName,
      @JsonKey(name: 'customer_photo') required final String? customerPhoto,
      @JsonKey(name: 'driver_photo') required final String? driverPhoto,
      @JsonKey(name: 'passenger_count') required final int passengerCount,
      @JsonKey(name: 'created_at') required final String createdAt,
      @JsonKey(name: 'updated_at')
      required final String updatedAt}) = _$ServiceRequestImpl;

  factory _ServiceRequest.fromJson(Map<String, dynamic> json) =
      _$ServiceRequestImpl.fromJson;

  @override
  int get id;
  @override
  int get code;
  @override
  String get status;
  @override
  @JsonKey(name: 'pickup_latitude')
  double get pickupLatitude;
  @override
  @JsonKey(name: 'pickup_longitude')
  double get pickupLongitude;
  @override
  @JsonKey(name: 'pickup_address')
  String get pickupAddress;
  @override
  @JsonKey(name: 'dropoff_latitude')
  double? get dropOffLatitude;
  @override
  @JsonKey(name: 'dropoff_longitude')
  double? get dropOffLongitude;
  @override
  @JsonKey(name: 'dropoff_address')
  String? get dropOffAddress;
  @override
  @JsonKey(name: 'service_type')
  String get serviceType;
  @override
  @JsonKey(name: 'request_type')
  String get requestType;
  @override
  @JsonKey(name: 'total_cost')
  double get totalCost;
  @override
  @JsonKey(name: 'payment_method')
  String get paymentMethod;
  @override
  @JsonKey(name: 'customer_name')
  String? get customerName;
  @override
  @JsonKey(name: 'driver_name')
  String? get driverName;
  @override
  @JsonKey(name: 'customer_photo')
  String? get customerPhoto;
  @override
  @JsonKey(name: 'driver_photo')
  String? get driverPhoto;
  @override
  @JsonKey(name: 'passenger_count')
  int get passengerCount;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String get updatedAt;

  /// Create a copy of ServiceRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceRequestImplCopyWith<_$ServiceRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
