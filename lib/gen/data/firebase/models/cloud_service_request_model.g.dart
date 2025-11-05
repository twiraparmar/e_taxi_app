// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/firebase/models/cloud_service_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CloudServiceRequestImpl _$$CloudServiceRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CloudServiceRequestImpl(
      requestId: (json['requestId'] as num).toInt(),
      code: (json['code'] as num).toInt(),
      pickupLatitude: (json['pickupLatitude'] as num).toDouble(),
      pickupLongitude: (json['pickupLongitude'] as num).toDouble(),
      pickupAddress: json['pickupAddress'] as String,
      dropoffLatitude: (json['dropoffLatitude'] as num?)?.toDouble(),
      dropoffLongitude: (json['dropoffLongitude'] as num?)?.toDouble(),
      dropoffAddress: json['dropoffAddress'] as String?,
      serviceType: json['serviceType'] as String,
      vehicleType: json['vehicleType'] as String,
      paymentMethod: json['paymentMethod'] as String,
      estimatedCost: (json['estimatedCost'] as num).toDouble(),
      createdAt: (json['createdAt'] as num).toInt(),
      passengerCount: (json['passengerCount'] as num).toInt(),
    );

Map<String, dynamic> _$$CloudServiceRequestImplToJson(
        _$CloudServiceRequestImpl instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'code': instance.code,
      'pickupLatitude': instance.pickupLatitude,
      'pickupLongitude': instance.pickupLongitude,
      'pickupAddress': instance.pickupAddress,
      'dropoffLatitude': instance.dropoffLatitude,
      'dropoffLongitude': instance.dropoffLongitude,
      'dropoffAddress': instance.dropoffAddress,
      'serviceType': instance.serviceType,
      'vehicleType': instance.vehicleType,
      'paymentMethod': instance.paymentMethod,
      'estimatedCost': instance.estimatedCost,
      'createdAt': instance.createdAt,
      'passengerCount': instance.passengerCount,
    };
