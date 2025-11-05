import 'package:flutter_geo_hash/flutter_geo_hash.dart';
import 'package:geolocator/geolocator.dart';

class GeoFireUtils {
  static final GeoFireUtils _instance = GeoFireUtils._internal();
  late final MyGeoHash geoHash;

  GeoFireUtils._internal() {
    geoHash = MyGeoHash();
  }

  // Factory method to return the singleton instance
  factory GeoFireUtils() {
    return _instance;
  }

  String geoHashForLocation(Position position, {int precision = 10}) {
    var geoPoint = GeoPoint(position.latitude, position.longitude);
    return geoHash.geoHashForLocation(geoPoint, precision: precision);
  }

  String geoHashForLatLng(double latitude, double longitude,
      {int precision = 10}) {
    var geoPoint = GeoPoint(latitude, longitude);
    return geoHash.geoHashForLocation(geoPoint, precision: precision);
  }

  List<List<String>> geoHashQueryBounds(Position position, double radiusInM) {
    var center = GeoPoint(position.latitude, position.longitude);
    return geoHash.geohashQueryBounds(center, radiusInM);
  }

  double distanceBetween(Position pointA, Position pointB) {
    var geoPointA = GeoPoint(pointA.latitude, pointA.longitude);
    var geoPointB = GeoPoint(pointB.latitude, pointB.longitude);
    return geoHash.distanceBetween(geoPointA, geoPointB);
  }

  double distanceBetweenGeoPoint(GeoPoint pointA, GeoPoint pointB) {
    return geoHash.distanceBetween(pointA, pointB);
  }
}
