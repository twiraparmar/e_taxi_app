import 'package:avees/strings/string_keys.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:avees/utils/map_cache_service.dart';
import 'package:avees/utils/debounce_service.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

import '../../../app/app_controller.dart';
import '../../../data/repository/app_repository.dart';
import '../../../data/repository/response_models/geo_address_model.dart';
import '../../../utils/logger.dart';

class LocationPickerController extends GetxController {
  // LatLng for the current center of the map
  Rx<LatLng> currentLocation =
      const LatLng(37.7749, -122.4194).obs; // Default to SF
  Rx<LatLng> selectedLocation =
      const LatLng(37.7749, -122.4194).obs; // Default to SF
  RxString address =
      ''.obs; // To store the user-entered or picked address string

  late GoogleMapController mapController;
  CancelToken? _cancelToken;

  @override
  onInit() {
    super.onInit();
    Position? currentLocation = Get.arguments;
    if (currentLocation != null) {
      this.currentLocation.value =
          LatLng(currentLocation.latitude, currentLocation.longitude);
      selectedLocation.value =
          LatLng(currentLocation.latitude, currentLocation.longitude);
      getAddressForLocation();
    }
  }

  // Method to get the user's current location
  Future<void> getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();

    // Request permission if not granted
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot retrieve location.');
    }

    // Retrieve the user's current location
    final Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final LatLng userLatLng = LatLng(position.latitude, position.longitude);

    // Update the state with the user's current location
    currentLocation.value = userLatLng;
    selectedLocation.value = userLatLng;

    // Animate the map to the user's location
    mapController.animateCamera(CameraUpdate.newLatLng(userLatLng));
  }

  // Method to confirm the selected location
  void confirmLocation() {
    if (address.value.isEmpty) {
      showErrorSnackBar(addressNotFound.tr, chooseAnotherLocation.tr);
      return;
    }
    // Prepare the result to send back
    final Map<String, dynamic> result = {
      'address': address.value,
      'latitude': selectedLocation.value.latitude,
      'longitude': selectedLocation.value.longitude,
    };

    // Send result back to the previous screen using Get.back()
    Get.back(result: result);
  }

  // Method to capture the map controller
  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  // Method to track the center of the map when it moves
  Future<void> onCameraMove(CameraPosition position) async {
    selectedLocation.value = position.target;
    // Debounce address lookup to reduce API calls
    DebounceService.debounce('address_lookup', Duration(milliseconds: 500), () {
      getAddressForLocation();
    });
  }

  Future<void> getAddressForLocation() async {
    _cancelToken?.cancel();
    _cancelToken = CancelToken();
    AppController appController = Get.find();
    var token = appController.getBearerToken();
    var latitude = selectedLocation.value.latitude;
    var longitude = selectedLocation.value.longitude;
    
    // Check cache first
    final cacheKey = MapCacheService.generateAddressKey(latitude, longitude);
    final cachedAddress = MapCacheService.getCachedAddress(cacheKey);
    
    if (cachedAddress != null) {
      address.value = cachedAddress.address;
      return;
    }
    
    Log().d('Getting address for location: $latitude, $longitude');
    address.value = '';
    var task = await AppRepository.instance
        .getAddress(token, latitude, longitude, cancelToken: _cancelToken);
    if (task.isSuccessful && task.response != null) {
      final geoAddress = task.response!.data;
      if (geoAddress != null) {
        address.value = geoAddress.address;
        // Cache the result
        MapCacheService.cacheAddress(cacheKey, geoAddress);
      }
    }
  }
}
