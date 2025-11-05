import '../../utils/functions_utils.dart';

class StraightRideLocationHolder {
  double? originLatitude;
  double? originLongitude;
  String? originAddress;
  double? destinationLatitude;
  double? destinationLongitude;
  String? destinationAddress;

  bool isValueSet() {
    return originLatitude != null &&
        originLongitude != null &&
        destinationLatitude != null &&
        destinationLongitude != null &&
        !isNullOrEmpty(originAddress) &&
        !isNullOrEmpty(destinationAddress);
  }

  @override
  String toString() {
    return 'StraightRideLocationHolder{originLatitude: $originLatitude, originLongitude: $originLongitude, originAddress: $originAddress, destinationLatitude: $destinationLatitude, destinationLongitude: $destinationLongitude, destinationAddress: $destinationAddress}';
  }
}
