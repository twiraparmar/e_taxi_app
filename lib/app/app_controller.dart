import 'dart:async';
import 'dart:io';

import 'package:avees/data/app_models/straight_ride_location_holder.dart';
import 'package:avees/data/firebase/cloud_firestore_database.dart';
import 'package:avees/data/firebase/firebase_auth_service.dart';
import 'package:avees/data/geofire/geo_fire_service.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/location_model.dart';
import 'package:avees/data/repository/response_models/user_model.dart';
import 'package:avees/ui/passenger/home/bottomsheet/vehicle_type.dart';
import 'package:avees/utils/logger.dart';
import 'package:avees/utils/shared_preference_utils.dart';
import 'package:avees/utils/map_cache_service.dart';
import 'package:avees/utils/debounce_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import '../data/firebase/models/driver_last_location_model.dart';
import '../data/firebase/models/user_last_location_model.dart';
import '../gen/assets.gen.dart';
import '../main.dart';
import '../ui/passenger/home/bottomsheet/service_type.dart';
import '../utils/geo_fire_utils.dart';

class AppController extends GetxController {
  final Rx<User?> _loggedInUser = Rx<User?>(null);
  String? accessToken;
  Function? _userListen;
  Function? _tokenListen;
  var currentPosition = Rx<Position?>(null);
  var currentPositionMarker = Rx<Set<Marker>>(<Marker>{});
  var mapMarkers = Rx<Set<Marker>>(<Marker>{});
  final _selectedServiceType = ServiceType.free.obs;
  final _selectedVehicleType = VehicleType.moto.obs;
  final List<String> _driversId = [];
  final _hasInternet = false.obs;
  final isServiceStarted = false.obs;
  final _notificationsEnabled = false.obs;
  late BitmapDescriptor driverMarkerMotoIcon;
  late BitmapDescriptor driverMarkerAutoIcon;
  StreamSubscription<Position?>? locationStreamSubscription;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _driverFetchStopped = false;
  StraightRideLocationHolder straightRideLocationHolder =
      StraightRideLocationHolder();
  
  // Caching and debouncing variables
  DateTime? _lastLocationUpdate;
  DateTime? _lastDriverFetch;
  DateTime? _lastFirebaseSave;
  static const Duration _locationUpdateInterval = Duration(seconds: 10);
  static const Duration _driverFetchInterval = Duration(seconds: 30);
  static const Duration _firebaseSaveInterval = Duration(seconds: 15);

  User? get loggedInUser => _loggedInUser.value;

  List<String> get driversId => _driversId;

  get hasInternet => _hasInternet.value;

  ServiceType get selectedServiceType => _selectedServiceType.value;

  VehicleType get selectedVehicleType => _selectedVehicleType.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    _connectivitySubscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      // Received changes in available connectivity types!
      _hasInternet.value = result.contains(ConnectivityResult.mobile) ||
          result.contains(ConnectivityResult.wifi);
    });
    initializeSession();
    driverMarkerMotoIcon = await BitmapDescriptor.asset(
      ImageConfiguration(),
      Assets.images.icMarkerMoto.path,
    );
    driverMarkerAutoIcon = await BitmapDescriptor.asset(
      ImageConfiguration(),
      Assets.images.icMarkerAuto.path,
    );
  }

  @override
  void dispose() {
    _userListen?.call();
    _tokenListen?.call();
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  void initializeSession() {
    var user = SharedPreferenceService.instance.getCurrentUser();
    if (user != null) {
      _loggedInUser.value = User.fromJson(user);
      accessToken = SharedPreferenceService.instance.getToken();
      _userListen = SharedPreferenceService.instance.preference
          .listenKey(keyCurrentUser, (user) {
        Log().d("User auth state changed $user");
        if (user != null) {
          _loggedInUser.value = User.fromJson(user);
        } else {
          _loggedInUser.value = null;
        }
      });
      _tokenListen = SharedPreferenceService.instance.preference
          .listenKey(keyAccessToken, (token) {
        Log().d("Token state changed $token");
        accessToken = token;
      });
    }
  }

  Future<void> signOut() async {
    if (accessToken != null && accessToken!.isNotEmpty) {
      await AppRepository.instance.signOut(accessToken!);
    }
    await FirebaseAuthService.signOut();
    await SharedPreferenceService.instance.clearUserData();
  }

  bool hasValidSession() {
    return loggedInUser != null && accessToken != null;
  }

  String getCurrentUserID() {
    return loggedInUser?.firebaseUid ?? "";
  }

  String getBearerToken() {
    return "Bearer $accessToken";
  }

  Future<void> getLastKnownLocation() async {
    currentPosition.value =
        await Geolocator.getLastKnownPosition().onError((error, stackTrace) {
      Log().d("getLastKnownLocation() failed to fetch");
      return null;
    });
    if (currentPosition.value != null) {
      straightRideLocationHolder.originLatitude =
          currentPosition.value!.latitude;
      straightRideLocationHolder.originLongitude =
          currentPosition.value!.longitude;
    }
  }

  Future<void> startListeningLocationUpdate() async {
    var locationPermission = await Permission.location.status.isGranted;
    bool isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.best,
    );
    if (locationPermission && isLocationServiceEnabled) {
      locationStreamSubscription =
          Geolocator.getPositionStream(locationSettings: locationSettings)
              .listen((Position? position) async {
        // Log().d("startListeningLocationUpdate >> $position");
        // Log().d(
        //     "Location updates should fetch driver ${!_driverFetchStopped} hasInternet $hasInternet ");
        currentPosition.value = position;
        if (position != null) {
          var markerId = MarkerId("my_location");
          var vehicleType = loggedInUser?.vehicleType ?? "";
          var markerIcon = vehicleType.toLowerCase() == VehicleType.auto.name
              ? driverMarkerAutoIcon
              : driverMarkerMotoIcon;
          var marker = Marker(
            markerId: markerId,
            icon: markerIcon,
            position: LatLng(position.latitude, position.longitude),
            rotation: position.heading,
          );
          currentPositionMarker.value.clear();
          currentPositionMarker.value.add(marker);
          if (straightRideLocationHolder.originLatitude == null) {
            straightRideLocationHolder.originLatitude = position.latitude;
            straightRideLocationHolder.originLongitude = position.longitude;
            fetchOriginAddress();
          }
        }
        
        // Optimize API calls with throttling
        if (hasInternet) {
          _throttledLocationUpdate(position);
        }
      });
    }
  }
  
  /// Throttled location update to reduce API calls
  void _throttledLocationUpdate(Position? position) {
    final now = DateTime.now();
    
    // Update location markers immediately (no API call)
    if (position != null) {
      // Only update if significant movement (reduces marker updates)
      if (_lastLocationUpdate == null || 
          now.difference(_lastLocationUpdate!) > _locationUpdateInterval) {
        _lastLocationUpdate = now;
        // Update markers here if needed
      }
    }
    
    // Throttle Firebase saves
    if (_lastFirebaseSave == null || 
        now.difference(_lastFirebaseSave!) > _firebaseSaveInterval) {
      _lastFirebaseSave = now;
      DebounceService.debounce('firebase_save', Duration(seconds: 2), () {
        saveLocationToFirebase();
      });
    }
    
    // Throttle driver fetching
    if (!_driverFetchStopped && 
        (_lastDriverFetch == null || 
         now.difference(_lastDriverFetch!) > _driverFetchInterval)) {
      _lastDriverFetch = now;
      DebounceService.debounce('driver_fetch', Duration(seconds: 5), () {
        getNearByDrivers();
      });
    }
  }

  Future<void> stopListeningLocationUpdate() async {
    await locationStreamSubscription?.cancel();
    locationStreamSubscription = null;
  }

  Future<void> saveLocationToFirebase() async {
    var position = currentPosition.value;
    var isDriverMode = loggedInUser?.activeAsDriver ?? false;
    var currentUserID = getCurrentUserID();
    if (position != null && currentUserID.isNotEmpty) {
      var geoHash = GeoFireUtils().geoHashForLocation(position);

      if (isDriverMode) {
        if (!isServiceStarted.value) return;
        var driverLastLocation = DriverLastLocation(
          latitude: position.latitude,
          longitude: position.longitude,
          heading: position.heading,
          geoHash: geoHash,
          vehicleType: loggedInUser?.vehicleType ?? "",
          lastUpdated: DateTime.now().millisecondsSinceEpoch,
        );
        await CloudFireStoreDatabase.instance
            .saveDriverLocation(currentUserID, driverLastLocation);
      } else {
        var userLastLocation = UserLastLocation(
          latitude: position.latitude,
          longitude: position.longitude,
          heading: position.heading,
          geoHash: geoHash,
          lastUpdated: DateTime.now().millisecondsSinceEpoch,
        );
        await CloudFireStoreDatabase.instance
            .saveUserLocation(currentUserID, userLastLocation);
      }
    }
  }

  Future<void> getNearByDrivers() async {
    var isDriverMode = loggedInUser?.activeAsDriver ?? false;
    if (isDriverMode) return;
    if (currentPosition.value != null) {
      var driverLocations = await GeoFireService.getDriverLocationWithInRadius(
          currentPosition.value!, selectedVehicleType.name);
      BitmapDescriptor markerIcon = driverMarkerMotoIcon;
      if (_selectedVehicleType.value == VehicleType.auto) {
        markerIcon = driverMarkerAutoIcon;
      }
      Set<Marker> markers = {};
      _driversId.clear();
      for (var dl in driverLocations) {
        String fUid = dl.id;
        _driversId.add(fUid);
        var markerId = MarkerId(fUid);
        var data = dl.data();
        var marker = Marker(
          markerId: markerId,
          icon: markerIcon,
          position: LatLng(data["latitude"], data["longitude"]),
          rotation: data["heading"],
        );
        markers.add(marker);
      }
      // Log().d("getNearByDrivers >> found ${driverLocations.length} driver/s");
      mapMarkers.value = markers;
    }
  }

  Future<String> calculateDriverTime(String firebaseUserId) async {
    if (currentPosition.value != null) {
      try {
        var marker = mapMarkers.value.firstWhere((e) {
          return e.markerId.value == firebaseUserId;
        });
        var latLng = marker.position;
        var org = Location(
            latitude: currentPosition.value!.latitude,
            longitude: currentPosition.value!.longitude);
        var dest =
            Location(latitude: latLng.latitude, longitude: latLng.longitude);
        
        // Check cache first
        final cacheKey = MapCacheService.generateDriverTimeKey(
          org.latitude, org.longitude, dest.latitude, dest.longitude);
        final cachedDuration = MapCacheService.getCachedDriverTime(cacheKey);
        
        if (cachedDuration != null) {
          if (cachedDuration >= 60) {
            return "${(cachedDuration / 60).toStringAsFixed(0)} min";
          } else {
            return "1 min";
          }
        }
        
        // If not cached, make API call
        var apiRequestTask = await AppRepository.instance
            .getRouteDetails(getBearerToken(), org, dest, null);
        if (apiRequestTask.isSuccessful && apiRequestTask.response != null) {
          var route = apiRequestTask.response!.data;
          if (route != null) {
            String numericString =
                route.duration.replaceAll(RegExp(r'[^0-9]'), '');
            int duration = int.parse(numericString);
            
            // Cache the result
            MapCacheService.cacheDriverTime(cacheKey, duration);
            
            if (duration >= 60) {
              return "${(duration / 60).toStringAsFixed(0)} min";
            } else {
              return "1 min";
            }
          } else {
            return "5 min";
          }
        }
      } catch (e) {
        return "5 min";
      }
    }
    return "5 min";
  }

  void stopNearByDriverFetching() {
    _driverFetchStopped = true;
    _driversId.clear();
    mapMarkers.value.clear();
  }

  void resumeNearByDriverFetching() {
    _driverFetchStopped = false;
  }

  void onServiceTypeChanged(ServiceType type) {
    _selectedServiceType.value = type;
  }

  Future<void> onVehicleTypeChanged(VehicleType type) async {
    _selectedVehicleType.value = type;
    if (!_driverFetchStopped) {
      await getNearByDrivers();
    }
  }

  Future<void> fetchOriginAddress() async {
    if (currentPosition.value == null) {
      await getLastKnownLocation();
    }
    if (straightRideLocationHolder.originLatitude != null &&
        straightRideLocationHolder.originLongitude != null &&
        hasValidSession()) {
      var task = await AppRepository.instance.getAddress(
          getBearerToken(),
          straightRideLocationHolder.originLatitude!,
          straightRideLocationHolder.originLongitude!);
      if (task.isSuccessful && task.response != null) {
        straightRideLocationHolder.originAddress = task.response!.data!.address;
      }
    }
  }

  Future<void> requestNotificationPermission() async {
    await _isAndroidPermissionGranted();
    await _requestPermissions();
  }

  Future<void> _isAndroidPermissionGranted() async {
    if (Platform.isAndroid) {
      final bool granted = await flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>()
              ?.areNotificationsEnabled() ??
          false;
      _notificationsEnabled.value = granted;
    }
  }

  Future<void> _requestPermissions() async {
    if (Platform.isIOS) {
      final bool? grantedNotificationPermission =
          await flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                  IOSFlutterLocalNotificationsPlugin>()
              ?.requestPermissions(
                alert: true,
                badge: true,
                sound: true,
              );
      _notificationsEnabled.value = grantedNotificationPermission ?? false;
    } else if (Platform.isAndroid) {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      final bool? grantedNotificationPermission =
          await androidImplementation?.requestNotificationsPermission();

      _notificationsEnabled.value = grantedNotificationPermission ?? false;
    }
  }
}
