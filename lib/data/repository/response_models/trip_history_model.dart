import 'package:avees/data/repository/response_models/service_request_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/trip_history_model.freezed.dart';

part '../../../gen/data/repository/response_models/trip_history_model.g.dart';

@freezed
class TripHistoryResponse with _$TripHistoryResponse {
  const factory TripHistoryResponse({
    required List<ServiceRequest> data,
    @JsonKey(name: 'current_page') required int currentPage,
    @JsonKey(name: 'last_page') required int lastPage,
  }) = _TripHistoryResponse;

  factory TripHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$TripHistoryResponseFromJson(json);
}
