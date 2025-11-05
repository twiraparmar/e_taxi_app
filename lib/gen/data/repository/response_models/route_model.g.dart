// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/route_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RouteImpl _$$RouteImplFromJson(Map<String, dynamic> json) => _$RouteImpl(
      duration: json['duration'] as String,
      distanceMeters: (json['distanceMeters'] as num?)?.toDouble(),
      encodedPolyline: json['encodedPolyline'] as String,
      origin: Location.fromJson(json['origin'] as Map<String, dynamic>),
      destination:
          Location.fromJson(json['destination'] as Map<String, dynamic>),
      legs: (json['legs'] as List<dynamic>)
          .map((e) => Leg.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RouteImplToJson(_$RouteImpl instance) =>
    <String, dynamic>{
      'duration': instance.duration,
      'distanceMeters': instance.distanceMeters,
      'encodedPolyline': instance.encodedPolyline,
      'origin': instance.origin,
      'destination': instance.destination,
      'legs': instance.legs,
    };

_$LegImpl _$$LegImplFromJson(Map<String, dynamic> json) => _$LegImpl(
      distanceMeters: (json['distanceMeters'] as num?)?.toDouble(),
      duration: json['duration'] as String,
    );

Map<String, dynamic> _$$LegImplToJson(_$LegImpl instance) => <String, dynamic>{
      'distanceMeters': instance.distanceMeters,
      'duration': instance.duration,
    };
