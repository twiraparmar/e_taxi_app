import 'package:avees/data/firebase/models/in_ride_chat_message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../utils/logger.dart';
import 'models/cloud_service_request_model.dart';
import 'models/driver_last_location_model.dart';
import 'models/user_last_location_model.dart';

class CloudFireStoreDatabase {
  late final FirebaseFirestore db;
  static const String collectionUserLocation = "user_location";
  static const String collectionDriverLocation = "driver_location";
  static const String collectionServiceRequest = "service_request";
  static const String collectionIncomingRequest = "incoming_request";
  static const String collectionOngoingRequest = "ongoing_request";
  static const String collectionInRideChat = "messages";

  CloudFireStoreDatabase._internal() {
    db = FirebaseFirestore.instance;
  }

  static final CloudFireStoreDatabase instance =
      CloudFireStoreDatabase._internal();

  void init() {
    Log().d("CloudFireStoreDatabase initialized");
  }

  Query<Map<String, dynamic>> getDriversWithInBounds(
      String startGeoHash, String endGeoHash, String vehicleType) {
    final onlineInterval =
        Timestamp.now().toDate().subtract(Duration(minutes: 2));
    return db
        .collection(collectionDriverLocation)
        .where('lastUpdated',
            isGreaterThanOrEqualTo: onlineInterval.millisecondsSinceEpoch)
        .where("vehicleType", isEqualTo: vehicleType)
        .orderBy('geoHash')
        .startAt([startGeoHash]).endAt([endGeoHash]);
  }

  Future<void> saveUserLocation(
      String currentUserID, UserLastLocation location) async {
    try {
      if (currentUserID.isNotEmpty) {
        await db
            .collection(collectionUserLocation)
            .doc(currentUserID)
            .set(location.toJson());
      }
    } catch (e) {
      Log().d("saveUserLocation >> failed to save $e");
    }
  }

  Future<void> saveDriverLocation(
      String currentUserID, DriverLastLocation location) async {
    try {
      if (currentUserID.isNotEmpty) {
        await db
            .collection(collectionDriverLocation)
            .doc(currentUserID)
            .set(location.toJson());
      }
    } catch (e) {
      Log().d("saveUserLocation >> failed to save $e");
    }
  }

  Future<void> saveServiceRequest(
      String driverID, CloudServiceRequest request) async {
    try {
      await db
          .collection(collectionServiceRequest)
          .doc(driverID)
          .collection(collectionIncomingRequest)
          .doc("req#${request.requestId}")
          .set(request.toJson());
    } catch (e) {
      Log().d("saveUserLocation >> failed to save $e");
    }
  }

  Future<void> deleteServiceRequest(String driverID, int requestId) async {
    try {
      await db
          .collection(collectionServiceRequest)
          .doc(driverID)
          .collection(collectionIncomingRequest)
          .doc("req#$requestId")
          .delete();
    } catch (e) {
      Log().d("deleteServiceRequest >> failed to delete $e");
    }
  }

  Future<void> deleteAllServiceRequests(String driverID) async {
    try {
      final incomingRequestsSnapshot = await db
          .collection(collectionServiceRequest)
          .doc(driverID)
          .collection(collectionIncomingRequest)
          .get();

      for (var requestDoc in incomingRequestsSnapshot.docs) {
        await requestDoc.reference.delete();
      }

      Log().d("deleteAllServiceRequests >> All service requests deleted for driver: $driverID");
    } catch (e) {
      Log().d("deleteAllServiceRequests >> Failed to delete service requests: $e");
    }
  }

  Stream<QuerySnapshot<Map<String, dynamic>>>
      getIncomingRequestCollectionStream(String driverID) {
    return db
        .collection(collectionServiceRequest)
        .doc(driverID)
        .collection(collectionIncomingRequest)
        .orderBy("requestId", descending: true)
        .snapshots();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> getActiveRequestDocStream(
      int requestID) {
    return db
        .collection(collectionOngoingRequest)
        .doc("req#$requestID")
        .snapshots();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> getDriverActiveRequest(
      String driverID) async {
    return await db
        .collection(collectionOngoingRequest)
        .where('driverId', isEqualTo: driverID)
        .orderBy('requestId', descending: true)
        .limit(1)
        .get();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> getCustomerActiveRequest(
      String customerID) async {
    return await db
        .collection(collectionOngoingRequest)
        .where('customerId', isEqualTo: customerID)
        .orderBy('requestId', descending: true)
        .limit(1)
        .get();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> getDriverLocationDocStream(
      String driverFUid) {
    return db.collection(collectionDriverLocation).doc(driverFUid).snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getInRideChatStream(
      int requestID) {
    return db
        .collection(collectionOngoingRequest)
        .doc("req#$requestID")
        .collection(collectionInRideChat)
        .orderBy("timestamp", descending: false)
        .snapshots();
  }

  Future<void> sendInRideTextMessage(int reqId, InRideChatMessage msg) async {
    try {
      await db
          .collection(collectionOngoingRequest)
          .doc("req#$reqId")
          .collection(collectionInRideChat)
          .add(msg.toJson());
    } catch (e) {
      Log().d("sendInRideTextMessage >> failed to save $e");
    }
  }
}
