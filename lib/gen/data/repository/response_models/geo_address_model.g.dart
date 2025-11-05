// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/geo_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GeoAddressImpl _$$GeoAddressImplFromJson(Map<String, dynamic> json) =>
    _$GeoAddressImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String,
    );

Map<String, dynamic> _$$GeoAddressImplToJson(_$GeoAddressImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
    };
