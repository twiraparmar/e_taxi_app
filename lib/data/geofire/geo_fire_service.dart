import 'package:avees/data/firebase/cloud_firestore_database.dart';
import 'package:avees/utils/geo_fire_utils.dart';
import 'package:avees/utils/logger.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_geo_hash/flutter_geo_hash.dart' as geo_hash;
import 'package:geolocator/geolocator.dart';

class GeoFireService {
  static Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>>
      getDriverLocationWithInRadius(Position position, String vehicleType,
          {double radiusInMeter = 2000}) async {
    List<QueryDocumentSnapshot<Map<String, dynamic>>> matchingDocs = [];
    try {
      var center = geo_hash.GeoPoint(position.latitude, position.longitude);

      // Each item in 'bounds' represents a startAt/endAt pair. We have to issue
      // a separate query for each pair. There can be up to 9 pairs of bounds
      // depending on overlap, but in most cases there are 4.
      List<List<String>> bounds =
          GeoFireUtils().geoHashQueryBounds(position, radiusInMeter);
      List<Future<QuerySnapshot<Map<String, dynamic>>>> futures = [];
      for (var b in bounds) {
        var q = CloudFireStoreDatabase.instance
            .getDriversWithInBounds(b[0], b[1], vehicleType);
        futures.add(q.get());
      }

      // Collect all the query results together into a single list
      List<QuerySnapshot<Map<String, dynamic>>> snapshots =
          await Future.wait<QuerySnapshot<Map<String, dynamic>>>(futures);
      for (QuerySnapshot<Map<String, dynamic>> snap in snapshots) {
        for (QueryDocumentSnapshot<Map<String, dynamic>> doc in snap.docs) {
          var lat = doc['latitude'];
          var lng = doc['longitude'];

          // We have to filter out a few false positives due to GeoHash
          // accuracy, but most will match
          double distanceInKm = GeoFireUtils()
              .distanceBetweenGeoPoint(geo_hash.GeoPoint(lat, lng), center);
          double distanceInM = distanceInKm * 1000;
          if (distanceInM <= radiusInMeter) {
            matchingDocs.add(doc);
          }
        }
      }
    } catch (e) {
      Log().d("geoquery >> error $e");
    }
    return matchingDocs;
  }
}
