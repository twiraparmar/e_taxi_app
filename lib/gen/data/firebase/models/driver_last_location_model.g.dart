// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/firebase/models/driver_last_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DriverLastLocationImpl _$$DriverLastLocationImplFromJson(
        Map<String, dynamic> json) =>
    _$DriverLastLocationImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      geoHash: json['geoHash'] as String,
      lastUpdated: (json['lastUpdated'] as num).toInt(),
      vehicleType: json['vehicleType'] as String,
      heading: (json['heading'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$DriverLastLocationImplToJson(
        _$DriverLastLocationImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'geoHash': instance.geoHash,
      'lastUpdated': instance.lastUpdated,
      'vehicleType': instance.vehicleType,
      'heading': instance.heading,
    };
