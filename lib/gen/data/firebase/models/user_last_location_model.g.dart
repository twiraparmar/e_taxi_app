// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/firebase/models/user_last_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserLastLocationImpl _$$UserLastLocationImplFromJson(
        Map<String, dynamic> json) =>
    _$UserLastLocationImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      geoHash: json['geoHash'] as String,
      lastUpdated: (json['lastUpdated'] as num).toInt(),
      heading: (json['heading'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$UserLastLocationImplToJson(
        _$UserLastLocationImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'geoHash': instance.geoHash,
      'lastUpdated': instance.lastUpdated,
      'heading': instance.heading,
    };
