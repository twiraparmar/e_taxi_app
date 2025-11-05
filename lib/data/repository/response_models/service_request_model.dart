import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/service_request_model.freezed.dart';

part '../../../gen/data/repository/response_models/service_request_model.g.dart';

@freezed
class ServiceRequest with _$ServiceRequest {
  const factory ServiceRequest({
    required int id,
    required int code,
    required String status,
    @JsonKey(name: 'pickup_latitude') required double pickupLatitude,
    @JsonKey(name: 'pickup_longitude') required double pickupLongitude,
    @JsonKey(name: 'pickup_address') required String pickupAddress,
    @JsonKey(name: 'dropoff_latitude') required double? dropOffLatitude,
    @JsonKey(name: 'dropoff_longitude') required double? dropOffLongitude,
    @JsonKey(name: 'dropoff_address') required String? dropOffAddress,
    @JsonKey(name: 'service_type') required String serviceType,
    @JsonKey(name: 'request_type') required String requestType,
    @JsonKey(name: 'total_cost') required double totalCost,
    @JsonKey(name: 'payment_method') required String paymentMethod,
    @JsonKey(name: 'customer_name') required String? customerName,
    @JsonKey(name: 'driver_name') required String? driverName,
    @JsonKey(name: 'customer_photo') required String? customerPhoto,
    @JsonKey(name: 'driver_photo') required String? driverPhoto,
    @JsonKey(name: 'passenger_count') required int passengerCount,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
  }) = _ServiceRequest;

  factory ServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestFromJson(json);
}
