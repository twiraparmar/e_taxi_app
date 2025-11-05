import 'dart:async';

import 'package:avees/app/app_controller.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/trip_cost_model.dart';
import 'package:avees/ui/passenger/home/home_controller.dart';
import 'package:avees/ui/passenger/payment_method/payment_method.dart';
import 'package:avees/utils/place_history_manager.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../data/repository/response_models/autocomplete_place_model.dart';
import '../../../../utils/logger.dart';
import '../../../../utils/shared_preference_utils.dart';
import '../../../widgets/no_driver_found_widget.dart';
import 'sheet_child_view_type.dart';

class BottomSheetContainerController extends GetxController
    with GetTickerProviderStateMixin {
  final PlaceHistoryManager _placeHistoryManager = PlaceHistoryManager();
  final Rx<List<PlacePrediction>> predictions = Rx([]);
  final sheetChildView = SheetChildViewType.requestView.obs;
  AnimationController? searchProgressController;
  final _searchProgress = 0.0.obs;
  final _extraPassengerCount = 0.obs;
  final _bottomSheetHeightFactor = 0.45.obs;
  final bottomSheetHeight = 0.0.obs;
  final _isSearchingForDriver = false.obs;
  var topHandleVisibility = true.obs;
  var isLoadingCostEstimation = false.obs;
  var estimatedTripCost = 0.0.obs;
  Timer? _timer;
  CancelToken? _cancelToken;

  get sheetHeightFactor => _bottomSheetHeightFactor.value;

  get extraPassengerCount => _extraPassengerCount.value;

  get searchProgress => _searchProgress.value;

  get isSearchingForDriver => _isSearchingForDriver.value;

  void incrementExtraPassenger() {
    if (_extraPassengerCount.value + 1 > 3) {
      _extraPassengerCount.value = 3;
    } else {
      _extraPassengerCount.value = _extraPassengerCount.value + 1;
    }
  }

  void decrementExtraPassenger() {
    if (_extraPassengerCount.value - 1 < 0) {
      _extraPassengerCount.value = 0;
    } else {
      _extraPassengerCount.value = _extraPassengerCount.value - 1;
    }
  }

  void resetExtraPassengerCount() {
    _extraPassengerCount.value = 0;
  }

  void onStartServiceSearching() {
    searchProgressController = AnimationController(
      /// [AnimationController]s can be created with `vsync: this` because of
      /// [TickerProviderStateMixin].
      vsync: this,
      duration: const Duration(seconds: 180),
    )
      ..addListener(() {
        _searchProgress.value = searchProgressController?.value ?? 0;
      })
      ..addStatusListener((status) {
        Log().d("Animation status $status");
        if (status == AnimationStatus.dismissed) {
          // animation ended
          cancelTimer();
          Get.dialog(NoDriverFound(
            onPressed: () {
              Get.back();
              onStartServiceSearching();
            },
          ));
        }
      });
    searchProgressController?.reverse(from: 1.0);
    AppController appController = Get.find();
    HomeController homeController = Get.find();
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (appController.driversId.isEmpty ||
          (homeController.nearByDrivers.isEmpty &&
              !homeController.hasReceivedValidNearByDrivers.value)) {
        Log().d("Searching driver from timer");
        homeController.searchNearByDrivers();
      } else {
        cancelTimer();
      }
    });
    _isSearchingForDriver.value = true;
  }

  void onCancelServiceSearching(bool updateView) {
    if (updateView) {
      sheetChildView.value = SheetChildViewType.requestView;
    }
    searchProgressController?.dispose();
    searchProgressController = null;
    _isSearchingForDriver.value = false;
    cancelTimer();
  }

  @override
  void onInit() {
    super.onInit();
    loadPlaceHistory();
  }

  @override
  void dispose() {
    searchProgressController?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void loadPlaceHistory() {
    predictions.value.clear();
    predictions.value = _placeHistoryManager.getHistory();
  }

  Future<void> fetchRouteEstimatedCost(
    String token,
    double originLatitude,
    double originLongitude,
    double destinationLatitude,
    double destinationLongitude,
    String serviceType,
    String vehicleType,
    int passengerCount,
  ) async {
    _cancelToken?.cancel();
    _cancelToken = CancelToken();
    isLoadingCostEstimation.value = true;
    estimatedTripCost.value = 0.0;
    var task = await AppRepository.instance.getEstimatedTripCost(
      token,
      originLatitude,
      originLongitude,
      destinationLatitude,
      destinationLongitude,
      serviceType,
      vehicleType,
      passengerCount,
      _cancelToken!,
    );
    if (task.isSuccessful && task.response != null) {
      TripCost response = task.response!.data!;
      estimatedTripCost.value = response.totalCost.toPrecision(2);
    }
    if (task.httpStatusCode != 499) {
      isLoadingCostEstimation.value = false;
    }
  }

  PaymentMethod getSelectedPaymentMethod() {
    return SharedPreferenceService.instance.getPaymentMethod();
  }
}
