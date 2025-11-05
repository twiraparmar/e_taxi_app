import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/trip_cost_model.freezed.dart';

part '../../../gen/data/repository/response_models/trip_cost_model.g.dart';

@freezed
class TripCost with _$TripCost {
  const factory TripCost({
    @JsonKey(name: 'total_cost') required double totalCost,
  }) = _TripCost;

  factory TripCost.fromJson(Map<String, dynamic> json) =>
      _$TripCostFromJson(json);
}
