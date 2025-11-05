import 'dart:io';

import 'package:avees/data/repository/api_request_task.dart';
import 'package:avees/data/repository/request_models/route_direction_request_model.dart';
import 'package:avees/data/repository/response_models/api_response_model.dart';
import 'package:avees/data/repository/response_models/autocomplete_place_model.dart';
import 'package:avees/data/repository/response_models/driver_availability_model.dart';
import 'package:avees/data/repository/response_models/driver_balance_model.dart';
import 'package:avees/data/repository/response_models/driver_model.dart';
import 'package:avees/data/repository/response_models/geo_address_model.dart';
import 'package:avees/data/repository/response_models/location_model.dart';
import 'package:avees/data/repository/response_models/near_by_driver_model.dart';
import 'package:avees/data/repository/response_models/route_model.dart';
import 'package:avees/data/repository/response_models/service_request_model.dart';
import 'package:avees/data/repository/response_models/trip_cost_model.dart';
import 'package:avees/data/repository/response_models/trip_history_model.dart';
import 'package:avees/data/repository/response_models/user_data_model.dart';
import 'package:avees/data/repository/retrofit.dart';
import 'package:avees/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../app/app_controller.dart';
import '../../app/app_routes.dart';
import 'extended_log_interceptor.dart';
import 'response_models/user_model.dart';
import 'response_models/user_rating_model.dart';

class AppRepository {
  static final AppRepository _instance = AppRepository._internal();
  late Dio _dio;
  late RestClient _client; // Provide a dio instance
  RestClient get getRetrofitClient => _client;

  AppRepository._internal() {
    var options = BaseOptions(
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 60),
    );
    _dio = Dio(options);
    if (!kReleaseMode) {
      _dio.interceptors.add(ExtendedLogInterceptor(
        requestBody: true,
        responseBody: true,
      ));
    }
    _client = RestClient(_dio);
  }

  static AppRepository get instance => _instance;

  Future<ApiRequestTask<ApiResponse<UserData>>> registerUser(
    String firebaseUid,
    String firebaseIdToken,
    String firstName,
    String lastName,
    String email,
    String phone,
    String phoneCountryCode,
    String signupWith,
    File? photo,
  ) async {
    try {
      // Perform the API call
      ApiResponse<UserData> response = await _client.registerUser(
          firebaseUid,
          firebaseIdToken,
          firstName,
          lastName,
          email,
          phone,
          phoneCountryCode,
          signupWith,
          photo);
      return ApiRequestTask<ApiResponse<UserData>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<UserData>>> loginUser(
    String firebaseUid,
    String firebaseIdToken,
    String email,
    String phone,
  ) async {
    try {
      // Perform the API call
      ApiResponse<UserData> response =
          await _client.login(firebaseUid, firebaseIdToken, email, phone);
      return ApiRequestTask<ApiResponse<UserData>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      final res = e.response;
      var statusCode = res == null ? 404 : res.statusCode ?? 500;
      if (statusCode == 401) {
        return ApiRequestTask(
          isSuccessful: false,
          httpStatusCode: statusCode,
          exception: e,
        );
      } else {
        return _handleDioException(e);
      }
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<dynamic>>> signOut(String token) async {
    try {
      // Perform the API call
      ApiResponse<dynamic> response = await _client.logout("Bearer $token");
      return ApiRequestTask<ApiResponse<dynamic>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<Driver>>> fetchDriverInformation(
      String token) async {
    try {
      // Perform the API call
      ApiResponse<Driver> response =
          await _client.fetchDriverInformation(token);
      return ApiRequestTask<ApiResponse<Driver>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<User>>> updateDriverProfile(
    String token,
    String firstName,
    String lastName,
    String email,
    String dob,
    File? photo,
  ) async {
    try {
      // Perform the API call
      ApiResponse<User> response = await _client.updateDriverProfile(
          token, firstName, lastName, email, dob, photo);
      return ApiRequestTask<ApiResponse<User>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<Driver>>> updateDrivingLicense(
    String token,
    String licenseNumber,
    String licenseExpiryDate,
    File? drivingLicenseFront,
    File? drivingLicenseBack,
  ) async {
    try {
      // Perform the API call
      ApiResponse<Driver> response = await _client.updateDrivingLicense(
          token,
          licenseNumber,
          licenseExpiryDate,
          drivingLicenseFront,
          drivingLicenseBack);
      return ApiRequestTask<ApiResponse<Driver>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<Driver>>> updateDriverSoatPhoto(
    String token,
    File? soatPhoto,
  ) async {
    try {
      // Perform the API call
      ApiResponse<Driver> response =
          await _client.updateDriverSoat(token, soatPhoto);
      return ApiRequestTask<ApiResponse<Driver>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<Driver>>> updateVehicleInformation(
    String token,
    String vehicleType,
    String vehicleBrand,
    String vehicleNumber,
    int vehicleManufactureYear,
    File? vehiclePhoto,
  ) async {
    try {
      // Perform the API call
      ApiResponse<Driver> response = await _client.updateVehicleInfo(
        token,
        vehicleType,
        vehicleBrand,
        vehicleNumber,
        vehicleManufactureYear,
        vehiclePhoto,
      );
      return ApiRequestTask<ApiResponse<Driver>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<Driver>>> validateDriverDocumentSubmission(
      String token) async {
    try {
      // Perform the API call
      ApiResponse<Driver> response =
          await _client.validateDriverDocumentSubmission(token);
      return ApiRequestTask<ApiResponse<Driver>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<User>>> changeUserMode(
    String token,
    int isDriver,
  ) async {
    try {
      // Perform the API call
      ApiResponse<User> response =
          await _client.changeUserMode(token, isDriver);
      return ApiRequestTask<ApiResponse<User>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<List<NearByDriver>>>>
      getNearByDriverDetails(
    String token,
    List<String> userIds,
  ) async {
    try {
      // Perform the API call
      ApiResponse<List<NearByDriver>> response =
          await _client.getNearByDriverDetails(token, userIds);
      return ApiRequestTask<ApiResponse<List<NearByDriver>>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<GeoAddress>>> getAddress(
      String token, double latitude, double longitude,
      {CancelToken? cancelToken}) async {
    try {
      // Perform the API call
      ApiResponse<GeoAddress> response = await _client.getAddressFromLatLng(
          token, latitude, longitude,
          cancelToken: cancelToken);
      return ApiRequestTask<ApiResponse<GeoAddress>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> createServiceRequest(
    String token,
    double pickupLatitude,
    double pickupLongitude,
    String pickupAddress,
    String pickupGeoHash,
    double? dropOffLatitude,
    double? dropOffLongitude,
    String? dropOffAddress,
    String serviceType,
    String requestType,
    int passengerCount,
    double estimatedCost,
    String paymentMethod,
  ) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response = await _client.createServiceRequest(
        token,
        pickupLatitude,
        pickupLongitude,
        pickupAddress,
        pickupGeoHash,
        dropOffLatitude,
        dropOffLongitude,
        dropOffAddress,
        serviceType,
        requestType,
        passengerCount,
        estimatedCost,
        paymentMethod,
      );
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> takeServiceRequest(
    String token,
    int requestId,
  ) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response =
          await _client.takeServiceRequest(token, requestId);
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> startTravel(
    String token,
    int requestId,
  ) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response =
          await _client.startTravel(token, requestId);
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> endTravel(
    String token,
    int requestId,
    double dropLat,
    double dropLng,
  ) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response =
          await _client.endTravel(token, requestId, dropLat, dropLng);
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> completeTravel(
    String token,
    int requestId,
    double rating,
  ) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response =
          await _client.completeTravel(token, requestId, rating);
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> cancelTravel(
    String token,
    int requestId,
    String cancelBy,
    String reason,
  ) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response =
          await _client.cancelTravel(token, requestId, cancelBy, reason);
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> lastOngoingTravel(
      String token, int isDriver) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response =
          await _client.lastOngoingTravel(token, isDriver);
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<DriverAvailability>>>
      checkDriverAvailability(String token, int driverId) async {
    try {
      // Perform the API call
      ApiResponse<DriverAvailability> response =
          await _client.checkDriverAvailability(token, driverId);
      return ApiRequestTask<ApiResponse<DriverAvailability>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> sendUserFeedback(
    String token,
    int requestId,
    double rating,
    String? comment,
  ) async {
    try {
      // Perform the API call
      ApiResponse<ServiceRequest> response =
          await _client.userFeedbackToDriver(token, requestId, rating, comment);
      return ApiRequestTask<ApiResponse<ServiceRequest>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<Route>>> getRouteDetails(
    String token,
    Location origin,
    Location destination,
    List<Intermediates>? intermediates,
  ) async {
    try {
      var request = RouteDirectionRequest(
        originLat: origin.latitude,
        originLng: origin.longitude,
        destinationLat: destination.latitude,
        destinationLng: destination.longitude,
        intermediates: intermediates,
      );
      // Perform the API call
      ApiResponse<Route> response =
          await _client.getRouteDetails(token, request);
      return ApiRequestTask<ApiResponse<Route>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<List<PlacePrediction>>>>
      getPlaceAutocompleteSuggestion(
    String token,
    String query,
    double? centerLat,
    double? centerLng,
    CancelToken cancelToken,
  ) async {
    try {
      // Perform the API call
      ApiResponse<List<PlacePrediction>> response =
          await _client.getPlaceAutocomplete(
              token, query, centerLat, centerLng, cancelToken);
      return ApiRequestTask<ApiResponse<List<PlacePrediction>>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<TripCost>>> getEstimatedTripCost(
    String token,
    double originLatitude,
    double originLongitude,
    double destinationLatitude,
    double destinationLongitude,
    String serviceType,
    String vehicleType,
    int passengerCount,
    CancelToken cancelToken,
  ) async {
    try {
      // Perform the API call
      ApiResponse<TripCost> response = await _client.getRouteEstimatedCost(
        token,
        originLatitude,
        originLongitude,
        destinationLatitude,
        destinationLongitude,
        serviceType,
        vehicleType,
        passengerCount,
        cancelToken,
      );
      return ApiRequestTask<ApiResponse<TripCost>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<TripHistoryResponse>>> getTripHistory(
    String token, {
    int page = 1,
  }) async {
    try {
      // Perform the API call
      ApiResponse<TripHistoryResponse> response = await _client.getTripHistory(
        token,
        page: page,
      );
      return ApiRequestTask<ApiResponse<TripHistoryResponse>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<DriverBalance>>> getDriverCurrentBalance(
      String token) async {
    try {
      // Perform the API call
      ApiResponse<DriverBalance> response =
          await _client.getDriverCurrentBalance(token);
      return ApiRequestTask<ApiResponse<DriverBalance>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return _handleGeneralException(e);
    }
  }

  Future<ApiRequestTask<ApiResponse<UserRating>>> getUserRating(
      String token) async {
    try {
      // Perform the API call
      ApiResponse<UserRating> response = await _client.getUserRating(token);
      return ApiRequestTask<ApiResponse<UserRating>>(
        isSuccessful: true,
        httpStatusCode: 200,
        response: response,
      );
    } on DioException catch (e) {
      if (kReleaseMode) {
        // In release mode, we can log the error to a crash reporting service
        await FirebaseCrashlytics.instance.recordError(e, null);
      }
      return _handleDioException(e);
    } catch (e) {
      if (kReleaseMode) {
        // In release mode, we can log the error to a crash reporting service
        await FirebaseCrashlytics.instance.recordError(e, null);
      }
      return _handleGeneralException(e);
    }
  }

  ApiRequestTask<T> _handleDioException<T>(DioException e) {
    // Handle Dio-specific errors
    final res = e.response;
    var statusCode = res == null ? 404 : res.statusCode ?? 500;
    if (e.type == DioExceptionType.cancel) {
      statusCode = 499;
    }
    if (statusCode == 401) {
      Get.isDialogOpen ?? Get.back();
      AppController appController = Get.find();
      appController.signOut();
      var currentRoute = Get.currentRoute;
      if (currentRoute != AppRoute.authOnBoard) {
        Get.offAllNamed(currentRoute);
      }
    }
    final data = res?.data;

    // Access specific fields from the response (like 'message')
    Exception exception = e;
    if (data != null && data is Map<String, dynamic>) {
      String? message = data['message'];
      exception =
          Exception("'$message' was thrown with status code $statusCode");
    }
    Log().e('DioException: ${res?.statusCode} -> ${res?.data}');
    return ApiRequestTask(
      isSuccessful: false,
      httpStatusCode: statusCode,
      exception: exception,
    );
  }

  ApiRequestTask<T> _handleGeneralException<T>(Object e) {
    // Handle other exceptions
    Log().e('An unexpected error occurred: $e');
    return ApiRequestTask<T>(
      isSuccessful: false,
      httpStatusCode: 500,
      exception: Exception("Unexpected error $e"),
    );
  }
}
