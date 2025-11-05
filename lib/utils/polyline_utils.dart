import 'package:avees/app/colors.dart';
import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PolylineUtils {
  static Future<Polyline> getPolyline(String encodedPolyline) async {
    var polylinePoints = await decodePolyline(encodedPolyline);
    return Polyline(
      polylineId: PolylineId("route_polyline"),
      color: AppColor.secondary100,
      width: 5,
      startCap: Cap.roundCap,
      endCap: Cap.roundCap,
      zIndex: 15,
      points: polylinePoints, // Decoded points
    );
  }

  // Async function to decode polyline without blocking
  static Future<List<LatLng>> decodePolyline(String encodedPolyline) async {
    // Runs decodePolyline in an isolated thread
    return await compute(_decodePolyline, encodedPolyline);
  }

  // A function to decode polyline (runs in the isolated thread)
  static List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> polylineCoordinates = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      polylineCoordinates.add(LatLng(lat / 1e5, lng / 1e5));
    }

    return polylineCoordinates;
  }
}
