import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/firebase/models/driver_last_location_model.freezed.dart';

part '../../../gen/data/firebase/models/driver_last_location_model.g.dart';

@freezed
class DriverLastLocation with _$DriverLastLocation {
  const factory DriverLastLocation({
    required double latitude,
    required double longitude,
    required String geoHash,
    required int lastUpdated,
    required String vehicleType,
    @Default(0) double heading,
  }) = _DriverLastLocation;

  factory DriverLastLocation.fromJson(Map<String, dynamic> json) =>
      _$DriverLastLocationFromJson(json);

  factory DriverLastLocation.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DriverLastLocation.fromJson(data);
  }
}
