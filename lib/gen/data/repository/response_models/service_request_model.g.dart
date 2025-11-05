// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/service_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceRequestImpl _$$ServiceRequestImplFromJson(Map<String, dynamic> json) =>
    _$ServiceRequestImpl(
      id: (json['id'] as num).toInt(),
      code: (json['code'] as num).toInt(),
      status: json['status'] as String,
      pickupLatitude: (json['pickup_latitude'] as num).toDouble(),
      pickupLongitude: (json['pickup_longitude'] as num).toDouble(),
      pickupAddress: json['pickup_address'] as String,
      dropOffLatitude: (json['dropoff_latitude'] as num?)?.toDouble(),
      dropOffLongitude: (json['dropoff_longitude'] as num?)?.toDouble(),
      dropOffAddress: json['dropoff_address'] as String?,
      serviceType: json['service_type'] as String,
      requestType: json['request_type'] as String,
      totalCost: (json['total_cost'] as num).toDouble(),
      paymentMethod: json['payment_method'] as String,
      customerName: json['customer_name'] as String?,
      driverName: json['driver_name'] as String?,
      customerPhoto: json['customer_photo'] as String?,
      driverPhoto: json['driver_photo'] as String?,
      passengerCount: (json['passenger_count'] as num).toInt(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$$ServiceRequestImplToJson(
        _$ServiceRequestImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'status': instance.status,
      'pickup_latitude': instance.pickupLatitude,
      'pickup_longitude': instance.pickupLongitude,
      'pickup_address': instance.pickupAddress,
      'dropoff_latitude': instance.dropOffLatitude,
      'dropoff_longitude': instance.dropOffLongitude,
      'dropoff_address': instance.dropOffAddress,
      'service_type': instance.serviceType,
      'request_type': instance.requestType,
      'total_cost': instance.totalCost,
      'payment_method': instance.paymentMethod,
      'customer_name': instance.customerName,
      'driver_name': instance.driverName,
      'customer_photo': instance.customerPhoto,
      'driver_photo': instance.driverPhoto,
      'passenger_count': instance.passengerCount,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
