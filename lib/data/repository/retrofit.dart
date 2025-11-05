import 'dart:io';
import 'package:avees/data/repository/request_models/route_direction_request_model.dart';
import 'package:avees/data/repository/response_models/api_response_model.dart';
import 'package:avees/data/repository/response_models/driver_model.dart';
import 'package:avees/data/repository/response_models/route_model.dart';
import 'package:avees/data/repository/response_models/service_request_model.dart';
import 'package:avees/data/repository/response_models/trip_history_model.dart';
import 'package:avees/data/repository/response_models/user_data_model.dart';
import 'package:avees/data/repository/response_models/user_rating_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart' hide Headers;

import 'response_models/autocomplete_place_model.dart';
import 'response_models/driver_availability_model.dart';
import 'response_models/driver_balance_model.dart';
import 'response_models/geo_address_model.dart';
import 'response_models/near_by_driver_model.dart';
import 'response_models/trip_cost_model.dart';
import 'response_models/user_model.dart';

part '../../gen/data/repository/retrofit.g.dart';

@RestApi(baseUrl: "https://avees.app/api/")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  // ----------- Common api end points start -------------

//   @GET('/me')
//   @Headers(<String, dynamic>{'Accept': 'application/json'})
//   Future<LoginResponse> me(
//     @Header('Authorization') String header,
//   );
//
//   @GET('/refresh')
//   @Headers(<String, dynamic>{'Accept': 'application/json'})
//   Future<LoginResponse> refreshToken(
//     @Header('Authorization') String header,
//   );

  @POST('/login')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<UserData>> login(
    @Part() String firebase_uid,
    @Part() String firebase_token,
    @Part() String email,
    @Part() String phone,
  );

  @POST('/logout')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<dynamic>> logout(
    @Header('Authorization') String token,
  );

//   @POST('/forgot-password')
//   @Headers(<String, dynamic>{'Accept': 'application/json'})
//   Future<CommonResponse> forgotPassword(
//     @Part() String email,
//   );
//
//   @POST('/upload/profile-image')
//   @Headers(<String, dynamic>{
//     'content-type': 'multipart/form-data',
//     'Accept': 'application/json'
//   })
//   Future<CommonResponse> uploadProfileImage(
//     @Header('Authorization') String header,
//     @Part() File profile_image, {
//     @SendProgress() ProgressCallback? onSendProgress,
//   });

  @GET('/routes/directions')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<Route>> getRouteDetails(
    @Header('Authorization') String token,
    @Body() RouteDirectionRequest bodyJson,
  );

// ----------- Common api end points end -------------

// ----------- Passenger api end points start -------------

  @POST('/register')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<UserData>> registerUser(
    @Part() String firebase_uid,
    @Part() String firebase_token,
    @Part() String first_name,
    @Part() String last_name,
    @Part() String email,
    @Part() String phone,
    @Part() String phone_country_code,
    @Part() String signup_with,
    @Part() File? photo,
  );

  @GET('/driver/profile')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<Driver>> fetchDriverInformation(
    @Header('Authorization') String token,
  );

  @POST('/user/update-profile')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<User>> updateDriverProfile(
    @Header('Authorization') String token,
    @Part() String first_name,
    @Part() String last_name,
    @Part() String email,
    @Part() String dob,
    @Part() File? profile_photo,
  );

  @POST('/driver/update-license')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<Driver>> updateDrivingLicense(
    @Header('Authorization') String token,
    @Part() String license_number,
    @Part() String license_expiry_date,
    @Part() File? driving_license_front,
    @Part() File? driving_license_back,
  );

  @POST('/driver/update-soat')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<Driver>> updateDriverSoat(
    @Header('Authorization') String token,
    @Part() File? soat_photo,
  );

  @POST('/driver/update-vehicle-info')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<Driver>> updateVehicleInfo(
    @Header('Authorization') String token,
    @Part() String vehicle_type,
    @Part() String vehicle_brand,
    @Part() String vehicle_number,
    @Part() int vehicle_manufacture_year,
    @Part() File? vehicle_photo,
  );

  @GET('/driver/validated-document-submission')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<Driver>> validateDriverDocumentSubmission(
    @Header('Authorization') String token,
  );

  @POST('/user/activate-driver-mode')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<User>> changeUserMode(
    @Header('Authorization') String token,
    @Part() int active_as_driver,
  );

  @POST('/nearby-driver-details')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<List<NearByDriver>>> getNearByDriverDetails(
    @Header('Authorization') String token,
    @Part(name: 'user_ids[]') List<String> userIds,
  );

  @GET('/geocode/address-from-coordinates')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<GeoAddress>> getAddressFromLatLng(
    @Header('Authorization') String token,
    @Query('latitude') double latitude,
    @Query('longitude') double longitude, {
    @CancelRequest() CancelToken? cancelToken,
  });

  @POST('/service-request/create')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> createServiceRequest(
    @Header('Authorization') String token,
    @Part() double pickup_latitude,
    @Part() double pickup_longitude,
    @Part() String pickup_address,
    @Part() String pickup_geohash,
    @Part() double? dropoff_latitude,
    @Part() double? dropoff_longitude,
    @Part() String? dropoff_address,
    @Part() String service_type,
    @Part() String request_type,
    @Part() int passenger_count,
    @Part() double estimated_cost,
    @Part() String payment_method,
  );

  @POST('/service-request/take')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> takeServiceRequest(
    @Header('Authorization') String token,
    @Part() int request_id,
  );

  @POST('/service-request/start-travel')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> startTravel(
    @Header('Authorization') String token,
    @Part() int request_id,
  );

  @POST('/service-request/end-travel')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> endTravel(
    @Header('Authorization') String token,
    @Part() int request_id,
    @Part() double dropoff_latitude,
    @Part() double dropoff_longitude,
  );

  @POST('/service-request/complete-travel')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> completeTravel(
    @Header('Authorization') String token,
    @Part() int request_id,
    @Part() double rating,
  );

  @POST('/service-request/cancel')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> cancelTravel(
    @Header('Authorization') String token,
    @Part() int request_id,
    @Part() String canceled_by,
    @Part() String cancel_reason,
  );

  @GET('/service-request/last-ongoing')
  @Headers(<String, dynamic>{
    'content-type': 'application/json',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> lastOngoingTravel(
    @Header('Authorization') String token,
    @Query('is_driver') int isDriver,
  );

  @GET('/driver/check-driver-availability')
  @Headers(<String, dynamic>{
    'content-type': 'application/json',
    'Accept': 'application/json'
  })
  Future<ApiResponse<DriverAvailability>> checkDriverAvailability(
    @Header('Authorization') String token,
    @Query('driver_id') int driverId,
  );

  @POST('/service-request/user-feedback')
  @Headers(<String, dynamic>{
    'content-type': 'multipart/form-data',
    'Accept': 'application/json'
  })
  Future<ApiResponse<ServiceRequest>> userFeedbackToDriver(
    @Header('Authorization') String token,
    @Part() int request_id,
    @Part() double rating,
    @Part() String? comment,
  );

  @GET('/places/auto-complete-place')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<List<PlacePrediction>>> getPlaceAutocomplete(
    @Header('Authorization') String token,
    @Query('query') String query,
    @Query('center_lat') double? centerLat,
    @Query('center_lng') double? centerLng,
    @CancelRequest() CancelToken cancelToken,
  );

  @GET('/calculations/estimate-cost')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<TripCost>> getRouteEstimatedCost(
    @Header('Authorization') String token,
    @Query('origin_latitude') double originLatitude,
    @Query('origin_longitude') double originLongitude,
    @Query('destination_latitude') double destinationLatitude,
    @Query('destination_longitude') double destinationLongitude,
    @Query('service_type') String serviceType,
    @Query('vehicle_type') String vehicleType,
    @Query('passenger_count') int passengerCount,
    @CancelRequest() CancelToken cancelToken,
  );

  @GET('/service-request/history')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<TripHistoryResponse>> getTripHistory(
    @Header('Authorization') String token, {
    @Query('per_page') int perPage = 20,
    @Query('page') int page = 1,
  });

  @GET('/driver/balance')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<DriverBalance>> getDriverCurrentBalance(
      @Header('Authorization') String token);

  @GET('/user/rating')
  @Headers(<String, dynamic>{'Accept': 'application/json'})
  Future<ApiResponse<UserRating>> getUserRating(
      @Header('Authorization') String token);

// @GET('/notifications/count/customer')
// @Headers(<String, dynamic>{'Accept': 'application/json'})
// Future<CommonResponse> notificationCount(
//   @Header('Authorization') String token,
// );
//
// @POST('/like/review')
// @Headers(<String, dynamic>{
//   'content-type': 'multipart/form-data',
//   'Accept': 'application/json'
// })
// Future<CommonResponse> likeReview(
//   @Header('Authorization') String token,
//   @Part() int review_id,
// );
//
// @GET('/filter/review')
// @Headers(<String, dynamic>{'Accept': 'application/json'})
// Future<ReviewListResponse> filterReviewByCategory(
//   @Header('Authorization') String token,
//   @Query('merchant_id') int merchant_id,
//   @Query('category') String category,
// );
//
// @POST('/update/dec-reason-shown')
// @Headers(<String, dynamic>{
//   'content-type': 'multipart/form-data',
//   'Accept': 'application/json'
// })
// Future<CommonResponse> declineReasonViewed(
//   @Header('Authorization') String token,
//   @Part() int submission_id,
// );

// ----------- Client api end points end -------------
}
