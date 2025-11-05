import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/firebase/models/user_last_location_model.freezed.dart';

part '../../../gen/data/firebase/models/user_last_location_model.g.dart';

@freezed
class UserLastLocation with _$UserLastLocation {
  const factory UserLastLocation({
    required double latitude,
    required double longitude,
    required String geoHash,
    required int lastUpdated,
    @Default(0) double heading,
  }) = _UserLastLocation;

  factory UserLastLocation.fromJson(Map<String, dynamic> json) =>
      _$UserLastLocationFromJson(json);

  factory UserLastLocation.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserLastLocation.fromJson(data);
  }
}
