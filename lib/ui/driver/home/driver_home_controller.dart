import 'dart:async';

import 'package:avees/app/app_controller.dart';
import 'package:avees/data/firebase/cloud_firestore_database.dart';
import 'package:avees/data/repository/api_request_task.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/request_models/route_direction_request_model.dart';
import 'package:avees/data/repository/response_models/api_response_model.dart';
import 'package:avees/data/repository/response_models/location_model.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/driver/home/driver_home_screen_ui_state.dart';
import 'package:avees/ui/passenger/home/bottomsheet/service_type.dart';
import 'package:avees/utils/polyline_utils.dart';
import 'package:avees/utils/map_cache_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_geo_hash/flutter_geo_hash.dart' as geo_hash;
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../../../data/firebase/models/in_ride_chat_message_model.dart';
import '../../../data/repository/response_models/service_request_model.dart';
import '../../../data/repository/response_models/user_model.dart';
import '../../../data/repository/response_models/user_rating_model.dart';
import '../../../gen/assets.gen.dart';
import '../../../utils/geo_fire_utils.dart';
import '../../../utils/logger.dart';
import '../../../utils/notification_utils.dart';
import '../../../utils/shared_preference_utils.dart';
import '../../common/chat/in_ride_chat_controller.dart';

class DriverHomeController extends GetxController {
  Position? position;
  GoogleMapController? mapController;
  late BitmapDescriptor pickPointMarkerIcon;
  late BitmapDescriptor dropPointMarkerIcon;
  var isMyLocationButtonVisible = true.obs;
  DriverHomeScreenUiState uiState = DriverHomeScreenUiState.fromDefaults();
  StreamSubscription? _incomingRequestStream;
  StreamSubscription? _activeRequestStream;
  final Rx<Map<String, dynamic>?> incomingRequest = Rx(null);
  final List<Map<String, dynamic>> _requestList = [];
  final Rx<Set<Marker>> mapMarkers = Rx<Set<Marker>>(<Marker>{});
  final Rx<Set<Polyline>> _polyLine = Rx(<Polyline>{});
  final Rx<String> _originDistance = Rx("");
  final Rx<String> _destinationDistance = Rx("");
  final Rx<Map<String, dynamic>?> activeRequest = Rx(null);
  final Rx<UserRating?> myRating = Rx(null);
  var currentBalance = 0.0.obs;
  StreamSubscription? _incomingMessageStream;
  String lastMessageDate = "";
  String authUserId = "";
  Timer? _timer;
  var remainingWaitingTime = 0.obs;
  var isMaxWaitingReached = false.obs;
  bool _isInActiveRide = false;

  Set<Polyline> get polyLine => _polyLine.value;
  int popCounter = 0;

  String get originDistance => _originDistance.value;

  String get destinationDistance => _destinationDistance.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    var user = SharedPreferenceService.instance.getCurrentUser();
    if (user != null) {
      authUserId = User.fromJson(user).firebaseUid;
    }
    CloudFireStoreDatabase.instance.init();
    pickPointMarkerIcon = await BitmapDescriptor.asset(
      ImageConfiguration(
        size: Size(24, 24),
      ),
      Assets.images.icPickupPoint.path,
    );
    dropPointMarkerIcon = await BitmapDescriptor.asset(
      ImageConfiguration(
        size: Size(24, 24),
      ),
      Assets.images.icDropPoint.path,
    );
    fetchCurrentBalance();
    fetchMyRatings();
  }

  @override
  void dispose() {
    super.dispose();
    mapController?.dispose();
    _incomingRequestStream?.cancel();
    cancelWaitingTimer();
  }

  Future<void> moveToMyLocation() async {
    getCurrentLocation().then((position) {
      this.position = position;
      mapController?.moveCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(position.latitude, position.longitude),
          18,
        ),
      );
    }).onError((error, stackTrace) {});
  }

  Future<Position> getCurrentLocation() async {
    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      timeLimit: Duration(seconds: 15),
    );

    return await Geolocator.getCurrentPosition(
        locationSettings: locationSettings);
  }

  void startService(AppController appController) {
    _incomingRequestStream?.cancel();
    _incomingRequestStream = CloudFireStoreDatabase.instance
        .getIncomingRequestCollectionStream(appController.getCurrentUserID())
        .listen((event) async {
      for (var change in event.docChanges) {
        switch (change.type) {
          case DocumentChangeType.added:
            Log().d("incomingRequestStream >> Added: ${change.doc.id}");
            var data = change.doc.data();
            if (data != null) {
              var nowMilli = DateTime.now().millisecondsSinceEpoch;
              if ((nowMilli - data['createdAt']).abs() <
                  Duration(minutes: 5).inMilliseconds) {
                _requestList.add(data);
              } else {
                Log().d("incomingRequestStream >> Ignored old request: $data");
                await rejectRequest(appController, data["requestId"]);
              }
            }
            break;
          case DocumentChangeType.modified:
            Log().d("incomingRequestStream >> Modified: ${change.doc.id}");
            break;
          case DocumentChangeType.removed:
            Log().d("incomingRequestStream >> Removed: ${change.doc.data()}");
            var data = change.doc.data();
            if (data != null) {
              _requestList
                  .removeWhere((map) => map["requestId"] == data["requestId"]);
            }
            break;
        }
      }
      if (!_isInActiveRide) {
        await _processNextRequestData();
      }
    }, onError: (error) {
      Log().d("incomingRequestStream >> error $error");
    });
  }

  void stopService(AppController appController) {
    uiState = DriverHomeScreenUiState.copyFrom(
      uiState,
      fab: DriverHomeFabType.idle,
    );
    _cleanUpRequestResources();
    _incomingRequestStream?.cancel();
    incomingRequest.value = null;
  }

  Future<void> rejectRequest(AppController appController, int requestId) async {
    Log().d("rejectRequest >> requestId: $requestId");
    await CloudFireStoreDatabase.instance
        .deleteServiceRequest(appController.getCurrentUserID(), requestId);
  }

  Future<bool> acceptRequest(AppController appController, int requestId) async {
    Log().d("acceptRequest >> requestId: $requestId");
    var task = await AppRepository.instance
        .takeServiceRequest(appController.getBearerToken(), requestId);
    if (task.isSuccessful && task.response != null) {
      var serviceRequest = task.response!.data;
      _isInActiveRide = true;
      await CloudFireStoreDatabase.instance
          .deleteServiceRequest(appController.getCurrentUserID(), requestId);
      if (serviceRequest != null && serviceRequest.status == 'taken') {
        activeRequestID = serviceRequest.id;
        startListeningActiveRequest(serviceRequest.id);
        startListeningForMessage(serviceRequest.id);
        uiState = DriverHomeScreenUiState.copyFrom(
          uiState,
          fab: DriverHomeFabType.ride,
          body: DriverHomeBodyType.ride,
        );
        return true;
      } else {
        _isInActiveRide = false;
        return false;
      }
    }
    return false;
  }

  Future<bool> startTravel(AppController appController, int requestId) async {
    Log().d("startTravel >> requestId: $requestId");
    var task = await AppRepository.instance
        .startTravel(appController.getBearerToken(), requestId);
    if (task.isSuccessful && task.response != null) {
      var serviceRequest = task.response!.data;
      if (serviceRequest != null && serviceRequest.status == 'started') {
        uiState = DriverHomeScreenUiState.copyFrom(
          uiState,
          fab: DriverHomeFabType.ride,
          body: DriverHomeBodyType.ride,
        );
        return true;
      } else {
        return false;
      }
    }
    return false;
  }

  Future<ServiceRequest?> endTravel(
      AppController appController, int requestId) async {
    Log().d("endTravel >> requestId: $requestId");
    var currentLocation = await getCurrentLocation();
    var task = await AppRepository.instance.endTravel(
        appController.getBearerToken(),
        requestId,
        currentLocation.latitude,
        currentLocation.longitude);
    if (task.isSuccessful && task.response != null) {
      var serviceRequest = task.response!.data;
      if (serviceRequest != null && serviceRequest.status == 'ended') {
        uiState = DriverHomeScreenUiState.copyFrom(
          uiState,
          fab: DriverHomeFabType.idle,
          body: DriverHomeBodyType.idle,
        );
        return serviceRequest;
      } else {
        return null;
      }
    }
    return null;
  }

  void _cleanUpRequestResources() {
    mapMarkers.value.clear();
    _requestList.clear();
    _polyLine.value.clear();
    _originDistance.value = "";
    _destinationDistance.value = "";
  }

  void _fitPolyline(List<LatLng> polylinePoints) {
    if (polylinePoints.isEmpty) return;

    // Initialize bounds with the first point
    LatLngBounds bounds = LatLngBounds(
      southwest: polylinePoints.first,
      northeast: polylinePoints.first,
    );

    // Extend bounds to include all points
    for (LatLng point in polylinePoints) {
      bounds = _boundsIncluding(bounds, point);
    }

    // Move or animate the camera to fit the bounds
    mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 50), // Padding added (e.g., 50px)
    );
  }

  // Helper function to extend LatLngBounds
  LatLngBounds _boundsIncluding(LatLngBounds bounds, LatLng point) {
    return LatLngBounds(
      southwest: LatLng(
        (point.latitude < bounds.southwest.latitude)
            ? point.latitude
            : bounds.southwest.latitude,
        (point.longitude < bounds.southwest.longitude)
            ? point.longitude
            : bounds.southwest.longitude,
      ),
      northeast: LatLng(
        (point.latitude > bounds.northeast.latitude)
            ? point.latitude
            : bounds.northeast.latitude,
        (point.longitude > bounds.northeast.longitude)
            ? point.longitude
            : bounds.northeast.longitude,
      ),
    );
  }

  Future<void> _processNextRequestData() async {
    Log().d("_processNextRequestData Size: ${_requestList.length}");
    if (_requestList.isNotEmpty) {
      AppController appController = Get.find();
      var data = _requestList.last;
      var position = appController.currentPosition.value;
      try {
        if (position != null) {
          _polyLine.value.clear();
          var origin = Location(
              latitude: position.latitude, longitude: position.longitude);
          var destination = _getDestinationLocation(data);
          var intermediates = _getIntermediates(data);

          // Check cache first for route
          final routeCacheKey = MapCacheService.generateRouteKey(
            origin.latitude, origin.longitude, 
            destination.latitude, destination.longitude, 
            intermediates?.map((i) => {'lat': i.lat, 'lng': i.lng}).toList());
          
          var route = MapCacheService.getCachedRoute(routeCacheKey);
          
          if (route != null) {
            Log().d("Using cached route data");
            _updateDistances(route, data);
            var polyline = await PolylineUtils.getPolyline(route.encodedPolyline);
            _updateMap(polyline, data, destination);
          } else {
            Log().d(
                "received data get route ${DateTime.now().millisecondsSinceEpoch}");
            var routeResponse = await AppRepository.instance.getRouteDetails(
                appController.getBearerToken(),
                origin,
                destination,
                intermediates);
            if (routeResponse.isSuccessful && routeResponse.response != null) {
              route = routeResponse.response!.data!;
              // Cache the route
              MapCacheService.cacheRoute(routeCacheKey, route);
              _updateDistances(route, data);
              Log().d(
                  "received data get polyline ${DateTime.now().millisecondsSinceEpoch}");
              var polyline =
                  await PolylineUtils.getPolyline(route.encodedPolyline);
              _updateMap(polyline, data, destination);
            }
          }
        }
      } catch (error) {
        Log().e("Error in _processNextRequestData: $data");
        Log().e("Error in _processNextRequestData: $error");
      }
      showNotification(
          title: rideRequestNotificationTitle.tr,
          body: rideRequestNotificationMsg.tr);

      uiState = DriverHomeScreenUiState.copyFrom(uiState,
          fab: DriverHomeFabType.none);
      incomingRequest.value = data;
    } else {
      incomingRequest.value = null;
      uiState = DriverHomeScreenUiState.copyFrom(uiState,
          fab: DriverHomeFabType.idle);
      _cleanUpRequestResources();
      moveToMyLocation();
    }
  }

  Location _getDestinationLocation(Map<String, dynamic> data) {
    return data['serviceType'] != ServiceType.free.name
        ? Location(
            latitude: data['dropoffLatitude'],
            longitude: data['dropoffLongitude'])
        : Location(
            latitude: data['pickupLatitude'],
            longitude: data['pickupLongitude']);
  }

  List<Intermediates> _getIntermediates(Map<String, dynamic> data) {
    return data['serviceType'] != ServiceType.free.name
        ? [
            Intermediates(
                lat: data['pickupLatitude'], lng: data['pickupLongitude'])
          ]
        : [];
  }

  void _updateDistances(var route, Map<String, dynamic> data) {
    if (route?.distanceMeters == null) return;

    if (data['serviceType'] != ServiceType.free.name &&
        route!.legs.length > 1) {
      _originDistance.value =
          _formatDistance(route.legs[0].distanceMeters ?? 0.0);
      _destinationDistance.value =
          _formatDistance(route.legs[1].distanceMeters ?? 0.0);
    } else {
      _originDistance.value = _formatDistance(route!.distanceMeters ?? 0.0);
    }
  }

  String _formatDistance(double distanceMeters) {
    return distanceMeters < 1000.0
        ? "${distanceMeters.toInt()} m"
        : "${(distanceMeters / 1000).toInt()} Km";
  }

  void _updateMap(
      Polyline polyline, Map<String, dynamic> data, Location destination) {
    _polyLine.value.add(polyline);
    _fitPolyline(polyline.points);
    mapMarkers.value.clear();

    if (data['serviceType'] != ServiceType.free.name) {
      _addMarker("pickup", pickPointMarkerIcon,
          LatLng(data['pickupLatitude'], data['pickupLongitude']));
      _addMarker("destination", dropPointMarkerIcon,
          LatLng(destination.latitude, destination.longitude));
    } else {
      _addMarker("destination", pickPointMarkerIcon,
          LatLng(destination.latitude, destination.longitude));
    }
  }

  void _addMarker(String id, BitmapDescriptor icon, LatLng position) {
    var marker = Marker(markerId: MarkerId(id), icon: icon, position: position);
    mapMarkers.value.add(marker);
  }

  void _resetUiState() {
    uiState =
        DriverHomeScreenUiState.copyFrom(uiState, fab: DriverHomeFabType.idle);
    _cleanUpRequestResources();
    moveToMyLocation();
  }

  void startListeningActiveRequest(int requestId) {
    _incomingRequestStream?.cancel();
    incomingRequest.value = null;
    _removeAllPendingRequests();
    AppController appController = Get.find();
    _activeRequestStream = CloudFireStoreDatabase.instance
        .getActiveRequestDocStream(requestId)
        .listen((snapshot) async {
      Log().d("startListeningActiveRequest >> data: ${snapshot.id}");
      var snapData = snapshot.data();
      if (activeRequest.value != null && snapData == null) {
        Log().d("startListeningActiveRequest >> request canceled");
        cancelWaitingTimer();
        stopListeningActiveRequest();
        _polyLine.value.clear();
        uiState = DriverHomeScreenUiState.copyFrom(uiState,
            fab: DriverHomeFabType.idle);

        if (appController.isServiceStarted.value) {
          startService(appController);
        }
        return;
      }
      activeRequest.value = snapData;
      if (polyLine.isEmpty) {
        var data = activeRequest.value;
        var position = appController.currentPosition.value;
        try {
          if (position != null && data != null) {
            if (data['status'] == 'started' && _timer != null) {
              cancelWaitingTimer();
            }
            var origin = Location(
                latitude: position.latitude, longitude: position.longitude);
            var destination = _getDestinationLocation(data);
            var intermediates = _getIntermediates(data);

            // Check cache first for route
            final routeCacheKey = MapCacheService.generateRouteKey(
              origin.latitude, origin.longitude, 
              destination.latitude, destination.longitude, 
              intermediates?.map((i) => {'lat': i.lat, 'lng': i.lng}).toList());
            
            var route = MapCacheService.getCachedRoute(routeCacheKey);
            
            if (route != null) {
              Log().d("Using cached route data for active request");
              _updateDistances(route, data);
              var polyline = await PolylineUtils.getPolyline(route.encodedPolyline);
              _updateMap(polyline, data, destination);
            } else {
              Log().d(
                  "received data get route ${DateTime.now().millisecondsSinceEpoch}");
              var routeResponse = await AppRepository.instance.getRouteDetails(
                  appController.getBearerToken(),
                  origin,
                  destination,
                  intermediates);
              if (routeResponse.isSuccessful && routeResponse.response != null) {
                route = routeResponse.response!.data!;
                // Cache the route
                MapCacheService.cacheRoute(routeCacheKey, route);
                _updateDistances(route, data);
                Log().d(
                    "received data get polyline ${DateTime.now().millisecondsSinceEpoch}");
                var polyline =
                    await PolylineUtils.getPolyline(route.encodedPolyline);
                _updateMap(polyline, data, destination);
              }
            }
          }
        } catch (error) {
          Log().e("Error in _processNextRequestData: $error");
        }
      }
    }, onError: (error) {
      Log().d("startListeningActiveRequest >> error $error");
    });
  }

  void stopListeningActiveRequest() {
    activeRequest.value = null;
    _isInActiveRide = false;
    _activeRequestStream?.cancel();
    stopListeningForMessages();
    _cleanUpRequestResources();
  }

  Future<void> fetchCurrentBalance() async {
    AppController appController = Get.find();
    var task = await AppRepository.instance
        .getDriverCurrentBalance(appController.getBearerToken());
    if (task.isSuccessful && task.response?.data != null) {
      currentBalance.value = task.response!.data!.currentBalance;
    }
  }

  Future<void> fetchMyRatings() async {
    AppController appController = Get.find();
    var task = await AppRepository.instance
        .getUserRating(appController.getBearerToken());
    if (task.isSuccessful && task.response?.data != null) {
      myRating.value = task.response!.data!;
    }
  }

  void startListeningForMessage(int reqId) {
    groupedMessages.clear();
    messageIds.clear();
    activeRequestID = reqId;
    _incomingMessageStream = CloudFireStoreDatabase.instance
        .getInRideChatStream(reqId)
        .listen((event) {
      for (var change in event.docChanges) {
        switch (change.type) {
          case DocumentChangeType.added:
            Log().d("listenForMessages >> Added: ${change.doc.id}");
            var data = change.doc.data();
            if (data != null) {
              if (!isChatWindowActive.value) {
                hasUnSeenMessage.value = true;
              }
              processSingleMessages(change.doc.id, data);
            }
            break;
          case DocumentChangeType.modified:
            Log().d("listenForMessages >> Modified: ${change.doc.id}");
            break;
          case DocumentChangeType.removed:
            Log().d("listenForMessages >> Removed: ${change.doc.data()}");
            break;
        }
      }
    }, onError: (error) {
      Log().d("listenForMessages >> error $error");
    });
  }

  void stopListeningForMessages() {
    _incomingMessageStream?.cancel();
  }

  /// Helper to Group Messages by Date
  List<dynamic> _groupMessagesByDate(List messages) {
    List<dynamic> groupedMessages = [];
    String? lastMessageDate;

    for (var message in messages) {
      final timestamp = (message['timestamp'] as Timestamp).toDate();
      final messageDate =
          DateFormat('dd MMM yyyy').format(timestamp); // Extract the date

      // If the date is different from the previous message's date, add a date header
      if (lastMessageDate != messageDate) {
        groupedMessages.add({
          "isDateHeader": true,
          "date": _formatDateHeader(timestamp),
          // Format: 'Today', 'Yesterday', or Date
        });
        lastMessageDate = messageDate;
      }

      // Add the message itself
      groupedMessages.add({
        "isDateHeader": false,
        "message": message,
      });
    }

    return groupedMessages;
  }

  void processSingleMessages(String msgId, Map<String, dynamic> message) {
    var chatMessage = InRideChatMessage.fromJson(message);

    // Check if the message has already been processed
    if (messageIds.contains(msgId)) {
      return; // Skip duplicate messages
    }

    // Add the message timestamp to the processed set
    messageIds.add(msgId);

    final timestamp =
        DateTime.fromMillisecondsSinceEpoch(chatMessage.timestamp);
    final messageDate =
        DateFormat('dd MMM yyyy').format(timestamp); // Extract the date

    // If the date is different from the previous message's date, add a date header
    if (lastMessageDate != messageDate) {
      groupedMessages.add({
        "isDateHeader": true,
        "isMine": false,
        "date": _formatDateHeader(timestamp),
        // Format: 'Today', 'Yesterday', or Date
      });
      lastMessageDate = messageDate;
    }

    // Add the message itself
    groupedMessages.add({
      "isDateHeader": false,
      "isMine": authUserId == chatMessage.senderId,
      "message": chatMessage.text,
      "timestamp": _formatTimeHeader(timestamp),
    });
  }

  /// Helper function to format date headers
  String _formatDateHeader(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (difference == 0) {
      return "Today";
    } else if (difference == 1) {
      return "Yesterday";
    } else {
      return DateFormat('dd MMM yyyy').format(date); // Example: "15 Oct 2023"
    }
  }

  /// Helper function to format date headers
  String _formatTimeHeader(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$remainingSeconds";
  }

  void checkForActiveRequest(LatLng position) {
    var map = activeRequest.value;
    Log().d("checkForActiveRequest pickup point reached");
    if (map != null) {
      var pickupLatitude = map["pickupLatitude"];
      var pickupLongitude = map["pickupLongitude"];
      var status = map["status"];
      if (status == "taken") {
        geo_hash.GeoPoint org =
            geo_hash.GeoPoint(position.latitude, position.longitude);
        geo_hash.GeoPoint dest =
            geo_hash.GeoPoint(pickupLatitude, pickupLongitude);
        var distanceBetweenGeoPoint =
            GeoFireUtils().distanceBetweenGeoPoint(org, dest) * 1000;
        Log().d(
            "checkForActiveRequest pickup point reached: distance $distanceBetweenGeoPoint m");
        if (distanceBetweenGeoPoint < 30 && _timer == null) {
          startWaitingTimer();
        }
      } else {
        isMaxWaitingReached.value = false;
        cancelWaitingTimer();
      }
    }
  }

  void startWaitingTimer() {
    if (_timer != null) {
      cancelWaitingTimer();
    }
    remainingWaitingTime.value = 240;
    isMaxWaitingReached.value = false;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      Log().d("startWaitingTimer value ${remainingWaitingTime.value}");
      if (remainingWaitingTime.value > 0) {
        remainingWaitingTime.value--;
        if (remainingWaitingTime.value == 1) {}
      } else {
        isMaxWaitingReached.value = true;
        cancelWaitingTimer(); // Stop the timer when it reaches 0
      }
    });
  }

  void cancelWaitingTimer() {
    _timer?.cancel();
    _timer = null;
    remainingWaitingTime.value = 0;
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> cancelTripOnTimeOut(
      String token, int requestId) async {
    return await AppRepository.instance
        .cancelTravel(token, requestId, "driver", "Waiting time exceeded");
  }

  Future<void> checkForDriverLastOngoingServiceRequest() async {
    AppController appController = Get.find();
    var apiRequestTask = await AppRepository.instance
        .lastOngoingTravel(appController.getBearerToken(), 1);
    if (apiRequestTask.isSuccessful && apiRequestTask.response != null) {
      var serviceRequest = apiRequestTask.response!.data;
      if (serviceRequest != null) {
        Log().d(
            "checkForLastOngoingServiceRequest >> ${serviceRequest.toJson()}");
        startListeningActiveRequest(serviceRequest.id);
        startListeningForMessage(serviceRequest.id);
        uiState = DriverHomeScreenUiState.copyFrom(
          uiState,
          fab: DriverHomeFabType.ride,
          body: DriverHomeBodyType.ride,
        );
      }
    }
  }

  Future<void> _removeAllPendingRequests() async {
    AppController appController = Get.find();
    _requestList.clear();
    await CloudFireStoreDatabase.instance
        .deleteAllServiceRequests(appController.getCurrentUserID());
  }
}
