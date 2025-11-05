import 'package:avees/app/app_controller.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/location_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repository/response_models/service_request_model.dart';

class TripHistoryController extends GetxController {
  final AppController appController = Get.find();
  final ScrollController _scrollController = ScrollController();
  final _tripHistory = <ServiceRequest>[].obs;
  final isLoading = false.obs;
  final isLoadingMapImage = false.obs;
  var encodedPolyline = "".obs;

  List<ServiceRequest> get tripHistory => _tripHistory;
  ServiceRequest? selectedTrip;
  int currentPage = 1;
  int lastPage = 1;

  ScrollController get scrollController => _scrollController;

  @override
  void onInit() {
    super.onInit();
    // Listen to the scroll controller
    _scrollController.addListener(() {
      // Check if the user has scrolled to the bottom
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent &&
          !isLoading.value &&
          currentPage < lastPage) {
        currentPage++;
        fetchTripHistory();
      }
    });
    fetchTripHistory();
  }

  @override
  dispose() {
    _scrollController.dispose(); // Dispose the scroll controller
    super.dispose();
  }

  Future<void> fetchTripHistory() async {
    isLoading.value = true;
    var task = await AppRepository.instance
        .getTripHistory(appController.getBearerToken(), page: currentPage);
    if (task.isSuccessful && task.response != null) {
      var response = task.response!;
      if (response.data!.data.isNotEmpty) {
        _tripHistory.addAll(response.data!.data);
        currentPage = response.data!.currentPage;
        lastPage = response.data!.lastPage;
      }
    }
    isLoading.value = false;
  }

  Future<void> fetchStaticMapRouteImage(
      double orgLat, double orgLng, double destLat, double destLng) async {
    isLoadingMapImage.value = true;
    var routeResponse = await AppRepository.instance.getRouteDetails(
        appController.getBearerToken(),
        Location(latitude: orgLat, longitude: orgLng),
        Location(latitude: destLat, longitude: destLng),
        null);
    if (routeResponse.isSuccessful && routeResponse.response != null) {
      var route = routeResponse.response!.data;
      if (route != null) {
        encodedPolyline.value = route.encodedPolyline;
      }
    }
    isLoadingMapImage.value = false;
  }
}
