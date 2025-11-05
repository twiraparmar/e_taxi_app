import 'dart:async';

import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/data/firebase/cloud_firestore_database.dart';
import 'package:avees/data/firebase/models/cloud_service_request_model.dart';
import 'package:avees/data/repository/api_request_task.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/api_response_model.dart';
import 'package:avees/data/repository/response_models/service_request_model.dart';
import 'package:avees/data/repository/response_models/user_rating_model.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/passenger/home/bottomsheet/bottom_sheet_container_controller.dart';
import 'package:avees/ui/passenger/home/bottomsheet/sheet_child_view_type.dart';
import 'package:avees/ui/passenger/home/bottomsheet/vehicle_type.dart';
import 'package:avees/ui/passenger/payment_method/payment_method.dart';
import 'package:avees/utils/notification_utils.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:avees/utils/map_cache_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_geo_hash/flutter_geo_hash.dart' as geo_hash;
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../../../data/app_models/straight_ride_location_holder.dart';
import '../../../data/firebase/models/in_ride_chat_message_model.dart';
import '../../../data/repository/response_models/location_model.dart';
import '../../../data/repository/response_models/near_by_driver_model.dart';
import '../../../data/repository/response_models/user_model.dart';
import '../../../gen/assets.gen.dart';
import '../../../utils/geo_fire_utils.dart';
import '../../../utils/logger.dart';
import '../../../utils/polyline_utils.dart';
import '../../../utils/shared_preference_utils.dart';
import '../../common/chat/in_ride_chat_controller.dart';
import 'bottomsheet/service_type.dart';

class HomeController extends GetxController {
  Position? position;
  double? pickupLatitude;
  double? pickupLongitude;
  String? pickupGeoHash;
  double rating = 0.0;
  final TextEditingController commentTextEditingController =
      TextEditingController();
  GoogleMapController? mapController;
  late BitmapDescriptor pickPointMarkerIcon;
  late BitmapDescriptor dropPointMarkerIcon;
  late BitmapDescriptor driverMarkerMotoIcon;
  late BitmapDescriptor driverMarkerAutoIcon;
  StreamSubscription? _activeRequestStream;
  StreamSubscription? _driverLocationStream;
  var isMyLocationButtonVisible = true.obs;
  var isBottomSheetVisible = true.obs;
  var isSearchInProgress = false.obs;
  var hasReceivedValidNearByDrivers = false.obs;
  RxList<NearByDriver> nearByDrivers = <NearByDriver>[].obs;
  final Rx<Map<String, dynamic>?> activeRequest = Rx(null);
  final Rx<Set<Marker>> mapMarkers = Rx<Set<Marker>>(<Marker>{});
  final Rx<Set<Polyline>> _polyLine = Rx(<Polyline>{});
  final Rx<UserRating?> myRating = Rx(null);
  StreamSubscription? _incomingMessageStream;
  String lastMessageDate = "";
  String authUserId = "";
  bool isArrivalNotificationShown = false;
  bool isLasOngoingRequestCheckDone = false;
  ServiceRequest? onSearchServiceRequest;

  Set<Polyline> get polyLine => _polyLine.value;
  int popCounter = 0;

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
    driverMarkerMotoIcon = await BitmapDescriptor.asset(
      ImageConfiguration(),
      Assets.images.icMarkerMoto.path,
    );
    driverMarkerAutoIcon = await BitmapDescriptor.asset(
      ImageConfiguration(),
      Assets.images.icMarkerAuto.path,
    );
    fetchMyRatings();
  }

  @override
  void dispose() {
    super.dispose();
    try {
      commentTextEditingController.dispose();
      mapController?.dispose();
      _activeRequestStream?.cancel();
      _driverLocationStream?.cancel();
    } catch (_) {}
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

  Future<bool> searchNearByDrivers() async {
    if (isSearchInProgress.value || hasReceivedValidNearByDrivers.value) {
      return false;
    }
    AppController appController = Get.find();
    if (appController.driversId.isEmpty) {
      nearByDrivers.clear();
      Log().d("searchNearByDrivers >> no nearby drivers");
      return false;
    }
    isSearchInProgress.value = true;
    hasReceivedValidNearByDrivers.value = false;
    nearByDrivers.clear();
    Log().d("searchNearByDrivers >> ${appController.driversId}");
    var driverResponse = await AppRepository.instance.getNearByDriverDetails(
        appController.getBearerToken(), appController.driversId);
    if (driverResponse.isSuccessful && driverResponse.response!.data != null) {
      hasReceivedValidNearByDrivers.value = true;
      nearByDrivers.value = driverResponse.response!.data!;
      Log().d("found data ${nearByDrivers.length}");
    }
    isSearchInProgress.value = false;
    return true;
  }

  void cancelDriverSearch() {
    nearByDrivers.clear();
    pickupLatitude = null;
    pickupLatitude = null;
    pickupGeoHash = null;
    isSearchInProgress.value = false;
    hasReceivedValidNearByDrivers.value = false;
    onSearchServiceRequest = null;
  }

  Future<ServiceRequest?> createFreeServiceRequest(
      String token, int passengerCount, VehicleType vehicleType) async {
    AppController appController = Get.find();
    var pickupPosition = appController.currentPosition.value;
    if (pickupPosition == null) {
      showErrorSnackBar(errorFailed.tr, "We could not get your location");
      return null;
    }
    pickupLatitude = pickupPosition.latitude;
    pickupLongitude = pickupPosition.longitude;
    pickupGeoHash = GeoFireUtils().geoHashForLocation(pickupPosition);

    Log().d(
        "createFreeServiceRequest lat $pickupLatitude lng $pickupLongitude geoHash $pickupGeoHash");
    var addressRequest = await AppRepository.instance
        .getAddress(token, pickupLatitude!, pickupLongitude!);
    String? pickupAddress = "";
    if (addressRequest.isSuccessful && addressRequest.response != null) {
      pickupAddress = addressRequest.response!.data?.address;
    }
    PaymentMethod paymentMethod =
        SharedPreferenceService.instance.getPaymentMethod();

    var serviceRequestResponse =
        await AppRepository.instance.createServiceRequest(
      token,
      pickupLatitude!,
      pickupLongitude!,
      pickupAddress!,
      pickupGeoHash!,
      null,
      null,
      null,
      vehicleType.name,
      ServiceType.free.name,
      passengerCount,
      0.0,
      paymentMethod.name,
    );
    if (serviceRequestResponse.isSuccessful &&
        serviceRequestResponse.response != null) {
      onSearchServiceRequest = serviceRequestResponse.response!.data!;
      //TODO need to remove this listener when cancel
      startListeningActiveRequest(onSearchServiceRequest!.id);
      startListeningForMessage(onSearchServiceRequest!.id);
    } else {
      onSearchServiceRequest = null;
      showErrorSnackBar(errorFailed.tr, "Service not available");
    }
    return onSearchServiceRequest;
  }

  Future<ServiceRequest?> createStraightServiceRequest(
      String token,
      int passengerCount,
      double estimatedCost,
      StraightRideLocationHolder route,
      ServiceType serviceType,
      VehicleType vehicleType) async {
    Log()
        .d("createStraightServiceRequest is valid route ${route.isValueSet()}");
    if (!route.isValueSet()) {
      return null;
    }
    String pickupGeoHash = GeoFireUtils()
        .geoHashForLatLng(route.originLatitude!, route.originLongitude!);
    PaymentMethod paymentMethod =
        SharedPreferenceService.instance.getPaymentMethod();
    var serviceRequestResponse =
        await AppRepository.instance.createServiceRequest(
      token,
      route.originLatitude!,
      route.originLongitude!,
      route.originAddress!,
      pickupGeoHash,
      route.destinationLatitude,
      route.destinationLongitude,
      route.destinationAddress,
      vehicleType.name,
      serviceType.name,
      passengerCount,
      estimatedCost,
      paymentMethod.name,
    );
    if (serviceRequestResponse.isSuccessful &&
        serviceRequestResponse.response != null) {
      onSearchServiceRequest = serviceRequestResponse.response!.data!;
      //TODO need to remove this listener when cancel
      startListeningActiveRequest(onSearchServiceRequest!.id);
      startListeningForMessage(onSearchServiceRequest!.id);
    } else {
      onSearchServiceRequest = null;
      showErrorSnackBar(errorFailed.tr, "Service not available");
    }
    return onSearchServiceRequest;
  }

  void startListeningActiveRequest(int requestId) {
    AppController appController = Get.find();
    BottomSheetContainerController controller = Get.find();
    mapMarkers.value.clear();
    isArrivalNotificationShown = false;
    _activeRequestStream = CloudFireStoreDatabase.instance
        .getActiveRequestDocStream(requestId)
        .listen((snapshot) async {
      var data = snapshot.data();
      Log().d(
          "startListeningActiveRequest >> data: ${snapshot.id} is null ${data == null}");
      if (data != null) {
        if (isSearchInProgress.value || nearByDrivers.isNotEmpty) {
          cancelDriverSearch();
        }
        if (data['status'] == 'completed') {
          isBottomSheetVisible.value = false;
        } else {
          isBottomSheetVisible.value = true;
        }
        showTripStatusNotification(data['status']);
        appController.stopNearByDriverFetching();
        controller.onCancelServiceSearching(false);
        if (controller.sheetChildView.value !=
            SheetChildViewType.activeRideView) {
          controller.sheetChildView.value = SheetChildViewType.activeRideView;
        }
        if (_driverLocationStream == null) {
          startListeningDriverLocation(data['driverId']);
        }
        var pMarkerId = MarkerId("pickup_point");
        bool isExists =
            mapMarkers.value.any((marker) => marker.markerId == pMarkerId);
        Log().d(
            "startListeningActiveRequest >> pickup point isExists $isExists");
        if (!isExists) {
          var marker = Marker(
            markerId: pMarkerId,
            icon: pickPointMarkerIcon,
            position: LatLng(data['pickupLatitude'], data['pickupLongitude']),
          );
          mapMarkers.value.add(marker);
        }
        if (data['dropoffLatitude'] != null &&
            data['dropoffLongitude'] != null) {
          var dMarkerId = MarkerId("dropoff_point");
          bool isExists =
              mapMarkers.value.any((marker) => marker.markerId == dMarkerId);
          Log().d(
              "startListeningActiveRequest >> drop point isExists $isExists");
          if (!isExists) {
            var marker = Marker(
              markerId: dMarkerId,
              icon: dropPointMarkerIcon,
              position:
                  LatLng(data['dropoffLatitude'], data['dropoffLongitude']),
            );
            mapMarkers.value.add(marker);
          }
        }
      } else {
        if (activeRequest.value != null) {
          Log().d("startListeningActiveRequest >> request canceled");
          clearTripResources();
          Get.offAllNamed(AppRoute.home);
        }
      }

      activeRequest.value = data;
    }, onError: (error) {
      Log().d("startListeningActiveRequest >> error $error");
    });
  }

  void stopListeningActiveRequest() {
    _activeRequestStream?.cancel();
    _activeRequestStream = null;
    stopListeningForMessages();
  }

  void startListeningDriverLocation(String driverFUid) {
    _driverLocationStream = CloudFireStoreDatabase.instance
        .getDriverLocationDocStream(driverFUid)
        .listen((snapshot) {
      Log().d("startListeningDriverLocation >> data: ${snapshot.id}");
      var data = snapshot.data();
      if (data != null) {
        var vehicleType = data['vehicleType'] ?? "";
        if (data['latitude'] != null && data['longitude'] != null) {
          var markerId = MarkerId("driver_location");
          mapMarkers.value.removeWhere((marker) => marker.markerId == markerId);
          var marker = Marker(
            markerId: markerId,
            icon: vehicleType == 'auto'
                ? driverMarkerAutoIcon
                : driverMarkerMotoIcon,
            position: LatLng(data['latitude'], data['longitude']),
            rotation: data['heading'],
          );
          mapMarkers.value.add(marker);
          if (_polyLine.value.isEmpty && activeRequest.value != null) {
            double pickupLat = activeRequest.value!['pickupLatitude'];
            double pickupLng = activeRequest.value!['pickupLongitude'];
            double? dropLat = activeRequest.value!['dropoffLatitude'];
            double? dropLng = activeRequest.value!['dropoffLongitude'];
            if (dropLat == null || dropLng == null) {
              dropLat = data['latitude'];
              dropLng = data['longitude'];
            }
            _getRoutePolyline(dropLat!, dropLng!, pickupLat, pickupLng);
          }
          // arrival notification
          if (activeRequest.value != null &&
              activeRequest.value!['status'] == 'taken' &&
              !isArrivalNotificationShown) {
            var current =
                geo_hash.GeoPoint(data['latitude'], data['longitude']);
            var pickup = geo_hash.GeoPoint(
                activeRequest.value!['pickupLatitude'],
                activeRequest.value!['pickupLongitude']);
            var distanceBetweenGeoPoint =
                GeoFireUtils().distanceBetweenGeoPoint(current, pickup) * 1000;
            if (distanceBetweenGeoPoint < 30) {
              isArrivalNotificationShown = true;
              showNotification(body: notificationMsgDriverReached.tr);
            }
          }
        }
      }
    }, onError: (error) {
      Log().d("startListeningDriverLocation >> error $error");
    });
  }

  void stopListeningDriverLocation() {
    _driverLocationStream?.cancel();
    _driverLocationStream = null;
  }

  Future<void> _getRoutePolyline(double driverLat, double driveLng,
      double pickupLat, double pickupLng) async {
    AppController appController = Get.find();
    var origin = Location(latitude: driverLat, longitude: driveLng);
    var destination = Location(latitude: pickupLat, longitude: pickupLng);
    
    // Check cache first for route
    final routeCacheKey = MapCacheService.generateRouteKey(
      origin.latitude, origin.longitude, 
      destination.latitude, destination.longitude, 
      null);
    
    var route = MapCacheService.getCachedRoute(routeCacheKey);
    
    if (route != null) {
      Log().d("_getRoutePolyline using cached route");
      var polyline = await PolylineUtils.getPolyline(route.encodedPolyline);
      _polyLine.value.add(polyline);
      _fitPolyline(polyline.points);
    } else {
      Log().d("_getRoutePolyline fetching");
      var routeResponse = await AppRepository.instance.getRouteDetails(
          appController.getBearerToken(), origin, destination, null);
      if (routeResponse.isSuccessful && routeResponse.response != null) {
        route = routeResponse.response!.data;
        if (route != null) {
          // Cache the route
          MapCacheService.cacheRoute(routeCacheKey, route);
          var polyline = await PolylineUtils.getPolyline(route.encodedPolyline);
          _polyLine.value.add(polyline);
          _fitPolyline(polyline.points);
        }
      }
    }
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

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> sendUserFeedback(
      String token, int requestId) {
    String comment = commentTextEditingController.text;
    return AppRepository.instance
        .sendUserFeedback(token, requestId, rating, comment);
  }

  Future<void> fetchMyRatings() async {
    AppController appController = Get.find();
    var task = await AppRepository.instance
        .getUserRating(appController.getBearerToken());
    if (task.isSuccessful && task.response?.data != null) {
      myRating.value = task.response!.data!;
    }
  }

  void clearTripResources() {
    rating = 0.0;
    _polyLine.value.clear();
    mapMarkers.value.clear();
    commentTextEditingController.text = "";
    activeRequest.value = null;
    isBottomSheetVisible.value = true;
    stopListeningActiveRequest();
    stopListeningDriverLocation();
  }

  void startListeningForMessage(int reqId) {
    groupedMessages.clear();
    messageIds.clear();
    activeRequestID = reqId;
    _incomingMessageStream = CloudFireStoreDatabase.instance
        .getInRideChatStream(reqId)
        .listen((event) async {
      for (var change in event.docChanges) {
        switch (change.type) {
          case DocumentChangeType.added:
            Log().d("listenForMessages >> Added: ${change.doc.id}");
            var data = change.doc.data();
            if (data != null) {
              if (!isChatWindowActive.value) {
                hasUnSeenMessage.value = true;
              }
              processSingleMessages(data);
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
    groupedMessages.clear();
    messageIds.clear();
    activeRequestID = 0;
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

  void processSingleMessages(Map<String, dynamic> message) {
    var chatMessage = InRideChatMessage.fromJson(message);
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

  void showTripStatusNotification(String status) {
    if ("taken" == status) {
      showNotification(body: notificationMsgDriverOnWay.tr);
    } else if ("started" == status) {
      showNotification(body: notificationMsgTripStarted.tr);
    } else if ("ended" == status) {
      showNotification(body: notificationMsgDestinationReached.tr);
    }
  }

  Future<void> cancelTripSearchByUser() async {
    if (onSearchServiceRequest != null) {
      AppController appController = Get.find();
      var requestId = onSearchServiceRequest!.id;
      await AppRepository.instance.cancelTravel(
          appController.getBearerToken(), requestId, "customer", "");
    }
  }

  Future<void> checkForUserLastOngoingServiceRequest() async {
    if (isLasOngoingRequestCheckDone) return;
    AppController appController = Get.find();
    var apiRequestTask = await AppRepository.instance
        .lastOngoingTravel(appController.getBearerToken(), 0);
    isLasOngoingRequestCheckDone = true;
    if (apiRequestTask.isSuccessful && apiRequestTask.response != null) {
      var serviceRequest = apiRequestTask.response!.data;
      if (serviceRequest != null) {
        Log().d(
            "checkForLastOngoingServiceRequest >> ${serviceRequest.toJson()}");
        startListeningActiveRequest(serviceRequest.id);
        startListeningForMessage(serviceRequest.id);
      }
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> cancelTrip(
      String token, int requestId) async {
    return await AppRepository.instance
        .cancelTravel(token, requestId, "customer", "User cancelled");
  }
}
