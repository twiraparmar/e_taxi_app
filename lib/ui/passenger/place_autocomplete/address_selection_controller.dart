import 'package:avees/app/app_controller.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/autocomplete_place_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressSelectionController extends GetxController
    with GetTickerProviderStateMixin {
  final AppController appController = Get.find();
  final FocusNode focusNodeOrigin = FocusNode();
  final FocusNode focusNodeDestination = FocusNode();
  final TextEditingController originAddressController = TextEditingController();
  final TextEditingController destinationAddressController =
      TextEditingController();
  AnimationController? searchProgressController;
  CancelToken? _cancelToken;
  bool isOriginSelected = false;
  RxList<PlacePrediction> suggestedPlaces = <PlacePrediction>[].obs;
  var searchProgress = 0.0.obs;
  var isPlaceSearching = false.obs;
  String lastSearchedPlace = "";

  @override
  void onInit() {
    super.onInit();
    focusNodeOrigin.addListener(() {
      if (focusNodeOrigin.hasFocus) {
        isOriginSelected = true;
      }
    });
    focusNodeDestination.addListener(() {
      if (focusNodeDestination.hasFocus) {
        isOriginSelected = false;
      }
    });
    // originAddressController.addListener(() async {
    //   await performPlaceSearch();
    // });
    // destinationAddressController.addListener(() async {
    //   await performPlaceSearch();
    // });
    searchProgressController = AnimationController(
      /// [AnimationController]s can be created with `vsync: this` because of
      /// [TickerProviderStateMixin].
      vsync: this,
      duration: const Duration(seconds: 1),
    )..addListener(() {
        searchProgress.value = searchProgressController?.value ?? 0;
      });
  }

  @override
  void dispose() {
    focusNodeOrigin.dispose();
    focusNodeDestination.dispose();
    originAddressController.dispose();
    destinationAddressController.dispose();
    searchProgressController?.dispose();
    super.dispose();
  }

  Future<void> performPlaceSearch() async {
    _cancelToken?.cancel();
    if (!isPlaceSearching.value) {
      searchProgressController
        ?..forward(from: 0)
        ..repeat();
      isPlaceSearching.value = true;
    }
    await getPlaceSuggestion();
  }

  Future<void> getPlaceSuggestion() async {
    String query = isOriginSelected
        ? originAddressController.text
        : destinationAddressController.text;
    if (lastSearchedPlace == query) {
      return;
    }
    if (query.isNotEmpty) {
      lastSearchedPlace = query;
      _cancelToken = CancelToken();
      var token = appController.getBearerToken();
      var latitude = appController.currentPosition.value?.latitude;
      var longitude = appController.currentPosition.value?.longitude;
      var task = await AppRepository.instance.getPlaceAutocompleteSuggestion(
          token, query, latitude, longitude, _cancelToken!);
      if (task.isSuccessful && task.response != null) {
        suggestedPlaces.clear();
        suggestedPlaces.addAll(task.response!.data!);
      }
      if (task.httpStatusCode != 499) {
        isPlaceSearching.value = false;
        searchProgressController?.stop();
      }
    } else {
      suggestedPlaces.clear();
    }
  }
}
