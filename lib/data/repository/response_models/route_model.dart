import 'package:freezed_annotation/freezed_annotation.dart';

import 'location_model.dart';

part '../../../gen/data/repository/response_models/route_model.freezed.dart';

part '../../../gen/data/repository/response_models/route_model.g.dart';

@freezed
class Route with _$Route {
  const factory Route({
    required String duration,
    required double? distanceMeters,
    required String encodedPolyline,
    required Location origin,
    required Location destination,
    required List<Leg> legs,
  }) = _Route;

  factory Route.fromJson(Map<String, dynamic> json) => _$RouteFromJson(json);
}

@freezed
class Leg with _$Leg {
  const factory Leg({
    required double? distanceMeters,
    required String duration,
  }) = _Leg;

  factory Leg.fromJson(Map<String, dynamic> json) => _$LegFromJson(json);
}
