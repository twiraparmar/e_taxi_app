import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/firebase/models/cloud_service_request_model.freezed.dart';

part '../../../gen/data/firebase/models/cloud_service_request_model.g.dart';

@freezed
class CloudServiceRequest with _$CloudServiceRequest {
  const factory CloudServiceRequest({
    required int requestId,
    required int code,
    required double pickupLatitude,
    required double pickupLongitude,
    required String pickupAddress,
    double? dropoffLatitude,
    double? dropoffLongitude,
    String? dropoffAddress,
    required String serviceType,
    required String vehicleType,
    required String paymentMethod,
    required double estimatedCost,
    required int createdAt,
    required int passengerCount,
  }) = _CloudServiceRequest;

  factory CloudServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$CloudServiceRequestFromJson(json);
}
