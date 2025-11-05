// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../data/repository/retrofit.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations

class _RestClient implements RestClient {
  _RestClient(
    this._dio, {
    this.baseUrl,
    this.errorLogger,
  }) {
    baseUrl ??= 'https://avees.app/api/';
  }

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<ApiResponse<UserData>> login(
    String firebase_uid,
    String firebase_token,
    String email,
    String phone,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{r'Accept': 'application/json'};
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'firebase_uid',
      firebase_uid,
    ));
    _data.fields.add(MapEntry(
      'firebase_token',
      firebase_token,
    ));
    _data.fields.add(MapEntry(
      'email',
      email,
    ));
    _data.fields.add(MapEntry(
      'phone',
      phone,
    ));
    final _options = _setStreamType<ApiResponse<UserData>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/login',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<UserData> _value;
    try {
      _value = ApiResponse<UserData>.fromJson(
        _result.data!,
        (json) => UserData.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<dynamic>> logout(String token) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<dynamic>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/logout',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<dynamic> _value;
    try {
      _value = ApiResponse<dynamic>.fromJson(
        _result.data!,
        (json) => json as dynamic,
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<Route>> getRouteDetails(
    String token,
    RouteDirectionRequest bodyJson,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(bodyJson.toJson());
    final _options = _setStreamType<ApiResponse<Route>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/routes/directions',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<Route> _value;
    try {
      _value = ApiResponse<Route>.fromJson(
        _result.data!,
        (json) => Route.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<UserData>> registerUser(
    String firebase_uid,
    String firebase_token,
    String first_name,
    String last_name,
    String email,
    String phone,
    String phone_country_code,
    String signup_with,
    File? photo,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'firebase_uid',
      firebase_uid,
    ));
    _data.fields.add(MapEntry(
      'firebase_token',
      firebase_token,
    ));
    _data.fields.add(MapEntry(
      'first_name',
      first_name,
    ));
    _data.fields.add(MapEntry(
      'last_name',
      last_name,
    ));
    _data.fields.add(MapEntry(
      'email',
      email,
    ));
    _data.fields.add(MapEntry(
      'phone',
      phone,
    ));
    _data.fields.add(MapEntry(
      'phone_country_code',
      phone_country_code,
    ));
    _data.fields.add(MapEntry(
      'signup_with',
      signup_with,
    ));
    if (photo != null) {
      _data.files.add(MapEntry(
        'photo',
        MultipartFile.fromFileSync(
          photo.path,
          filename: photo.path.split(Platform.pathSeparator).last,
        ),
      ));
    }
    final _options = _setStreamType<ApiResponse<UserData>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/register',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<UserData> _value;
    try {
      _value = ApiResponse<UserData>.fromJson(
        _result.data!,
        (json) => UserData.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<Driver>> fetchDriverInformation(String token) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<Driver>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/driver/profile',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<Driver> _value;
    try {
      _value = ApiResponse<Driver>.fromJson(
        _result.data!,
        (json) => Driver.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<User>> updateDriverProfile(
    String token,
    String first_name,
    String last_name,
    String email,
    String dob,
    File? profile_photo,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'first_name',
      first_name,
    ));
    _data.fields.add(MapEntry(
      'last_name',
      last_name,
    ));
    _data.fields.add(MapEntry(
      'email',
      email,
    ));
    _data.fields.add(MapEntry(
      'dob',
      dob,
    ));
    if (profile_photo != null) {
      _data.files.add(MapEntry(
        'profile_photo',
        MultipartFile.fromFileSync(
          profile_photo.path,
          filename: profile_photo.path.split(Platform.pathSeparator).last,
        ),
      ));
    }
    final _options = _setStreamType<ApiResponse<User>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/user/update-profile',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<User> _value;
    try {
      _value = ApiResponse<User>.fromJson(
        _result.data!,
        (json) => User.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<Driver>> updateDrivingLicense(
    String token,
    String license_number,
    String license_expiry_date,
    File? driving_license_front,
    File? driving_license_back,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'license_number',
      license_number,
    ));
    _data.fields.add(MapEntry(
      'license_expiry_date',
      license_expiry_date,
    ));
    if (driving_license_front != null) {
      _data.files.add(MapEntry(
        'driving_license_front',
        MultipartFile.fromFileSync(
          driving_license_front.path,
          filename:
              driving_license_front.path.split(Platform.pathSeparator).last,
        ),
      ));
    }
    if (driving_license_back != null) {
      _data.files.add(MapEntry(
        'driving_license_back',
        MultipartFile.fromFileSync(
          driving_license_back.path,
          filename:
              driving_license_back.path.split(Platform.pathSeparator).last,
        ),
      ));
    }
    final _options = _setStreamType<ApiResponse<Driver>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/driver/update-license',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<Driver> _value;
    try {
      _value = ApiResponse<Driver>.fromJson(
        _result.data!,
        (json) => Driver.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<Driver>> updateDriverSoat(
    String token,
    File? soat_photo,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    if (soat_photo != null) {
      _data.files.add(MapEntry(
        'soat_photo',
        MultipartFile.fromFileSync(
          soat_photo.path,
          filename: soat_photo.path.split(Platform.pathSeparator).last,
        ),
      ));
    }
    final _options = _setStreamType<ApiResponse<Driver>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/driver/update-soat',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<Driver> _value;
    try {
      _value = ApiResponse<Driver>.fromJson(
        _result.data!,
        (json) => Driver.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<Driver>> updateVehicleInfo(
    String token,
    String vehicle_type,
    String vehicle_brand,
    String vehicle_number,
    int vehicle_manufacture_year,
    File? vehicle_photo,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'vehicle_type',
      vehicle_type,
    ));
    _data.fields.add(MapEntry(
      'vehicle_brand',
      vehicle_brand,
    ));
    _data.fields.add(MapEntry(
      'vehicle_number',
      vehicle_number,
    ));
    _data.fields.add(MapEntry(
      'vehicle_manufacture_year',
      vehicle_manufacture_year.toString(),
    ));
    if (vehicle_photo != null) {
      _data.files.add(MapEntry(
        'vehicle_photo',
        MultipartFile.fromFileSync(
          vehicle_photo.path,
          filename: vehicle_photo.path.split(Platform.pathSeparator).last,
        ),
      ));
    }
    final _options = _setStreamType<ApiResponse<Driver>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/driver/update-vehicle-info',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<Driver> _value;
    try {
      _value = ApiResponse<Driver>.fromJson(
        _result.data!,
        (json) => Driver.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<Driver>> validateDriverDocumentSubmission(
      String token) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<Driver>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/driver/validated-document-submission',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<Driver> _value;
    try {
      _value = ApiResponse<Driver>.fromJson(
        _result.data!,
        (json) => Driver.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<User>> changeUserMode(
    String token,
    int active_as_driver,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'active_as_driver',
      active_as_driver.toString(),
    ));
    final _options = _setStreamType<ApiResponse<User>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/user/activate-driver-mode',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<User> _value;
    try {
      _value = ApiResponse<User>.fromJson(
        _result.data!,
        (json) => User.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<List<NearByDriver>>> getNearByDriverDetails(
    String token,
    List<String> userIds,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    userIds.forEach((i) {
      _data.fields.add(MapEntry('user_ids[]', i));
    });
    final _options = _setStreamType<ApiResponse<List<NearByDriver>>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/nearby-driver-details',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<List<NearByDriver>> _value;
    try {
      _value = ApiResponse<List<NearByDriver>>.fromJson(
        _result.data!,
        (json) => json is List<dynamic>
            ? json
                .map<NearByDriver>(
                    (i) => NearByDriver.fromJson(i as Map<String, dynamic>))
                .toList()
            : List.empty(),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<GeoAddress>> getAddressFromLatLng(
    String token,
    double latitude,
    double longitude, {
    CancelToken? cancelToken,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'latitude': latitude,
      r'longitude': longitude,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<GeoAddress>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/geocode/address-from-coordinates',
          queryParameters: queryParameters,
          data: _data,
          cancelToken: cancelToken,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<GeoAddress> _value;
    try {
      _value = ApiResponse<GeoAddress>.fromJson(
        _result.data!,
        (json) => GeoAddress.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> createServiceRequest(
    String token,
    double pickup_latitude,
    double pickup_longitude,
    String pickup_address,
    String pickup_geohash,
    double? dropoff_latitude,
    double? dropoff_longitude,
    String? dropoff_address,
    String service_type,
    String request_type,
    int passenger_count,
    double estimated_cost,
    String payment_method,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'pickup_latitude',
      pickup_latitude.toString(),
    ));
    _data.fields.add(MapEntry(
      'pickup_longitude',
      pickup_longitude.toString(),
    ));
    _data.fields.add(MapEntry(
      'pickup_address',
      pickup_address,
    ));
    _data.fields.add(MapEntry(
      'pickup_geohash',
      pickup_geohash,
    ));
    if (dropoff_latitude != null) {
      _data.fields.add(MapEntry(
        'dropoff_latitude',
        dropoff_latitude.toString(),
      ));
    }
    if (dropoff_longitude != null) {
      _data.fields.add(MapEntry(
        'dropoff_longitude',
        dropoff_longitude.toString(),
      ));
    }
    if (dropoff_address != null) {
      _data.fields.add(MapEntry(
        'dropoff_address',
        dropoff_address,
      ));
    }
    _data.fields.add(MapEntry(
      'service_type',
      service_type,
    ));
    _data.fields.add(MapEntry(
      'request_type',
      request_type,
    ));
    _data.fields.add(MapEntry(
      'passenger_count',
      passenger_count.toString(),
    ));
    _data.fields.add(MapEntry(
      'estimated_cost',
      estimated_cost.toString(),
    ));
    _data.fields.add(MapEntry(
      'payment_method',
      payment_method,
    ));
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/service-request/create',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> takeServiceRequest(
    String token,
    int request_id,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'request_id',
      request_id.toString(),
    ));
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/service-request/take',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> startTravel(
    String token,
    int request_id,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'request_id',
      request_id.toString(),
    ));
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/service-request/start-travel',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> endTravel(
    String token,
    int request_id,
    double dropoff_latitude,
    double dropoff_longitude,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'request_id',
      request_id.toString(),
    ));
    _data.fields.add(MapEntry(
      'dropoff_latitude',
      dropoff_latitude.toString(),
    ));
    _data.fields.add(MapEntry(
      'dropoff_longitude',
      dropoff_longitude.toString(),
    ));
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/service-request/end-travel',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> completeTravel(
    String token,
    int request_id,
    double rating,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'request_id',
      request_id.toString(),
    ));
    _data.fields.add(MapEntry(
      'rating',
      rating.toString(),
    ));
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/service-request/complete-travel',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> cancelTravel(
    String token,
    int request_id,
    String canceled_by,
    String cancel_reason,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'request_id',
      request_id.toString(),
    ));
    _data.fields.add(MapEntry(
      'canceled_by',
      canceled_by,
    ));
    _data.fields.add(MapEntry(
      'cancel_reason',
      cancel_reason,
    ));
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/service-request/cancel',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> lastOngoingTravel(
    String token,
    int isDriver,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'is_driver': isDriver};
    final _headers = <String, dynamic>{
      r'content-type': 'application/json',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
      contentType: 'application/json',
    )
        .compose(
          _dio.options,
          '/service-request/last-ongoing',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<DriverAvailability>> checkDriverAvailability(
    String token,
    int driverId,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'driver_id': driverId};
    final _headers = <String, dynamic>{
      r'content-type': 'application/json',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<DriverAvailability>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
      contentType: 'application/json',
    )
        .compose(
          _dio.options,
          '/driver/check-driver-availability',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<DriverAvailability> _value;
    try {
      _value = ApiResponse<DriverAvailability>.fromJson(
        _result.data!,
        (json) => DriverAvailability.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<ServiceRequest>> userFeedbackToDriver(
    String token,
    int request_id,
    double rating,
    String? comment,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'content-type': 'multipart/form-data',
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = FormData();
    _data.fields.add(MapEntry(
      'request_id',
      request_id.toString(),
    ));
    _data.fields.add(MapEntry(
      'rating',
      rating.toString(),
    ));
    if (comment != null) {
      _data.fields.add(MapEntry(
        'comment',
        comment,
      ));
    }
    final _options = _setStreamType<ApiResponse<ServiceRequest>>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/service-request/user-feedback',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<ServiceRequest> _value;
    try {
      _value = ApiResponse<ServiceRequest>.fromJson(
        _result.data!,
        (json) => ServiceRequest.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<List<PlacePrediction>>> getPlaceAutocomplete(
    String token,
    String query,
    double? centerLat,
    double? centerLng,
    CancelToken cancelToken,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'query': query,
      r'center_lat': centerLat,
      r'center_lng': centerLng,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<List<PlacePrediction>>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/places/auto-complete-place',
          queryParameters: queryParameters,
          data: _data,
          cancelToken: cancelToken,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<List<PlacePrediction>> _value;
    try {
      _value = ApiResponse<List<PlacePrediction>>.fromJson(
        _result.data!,
        (json) => json is List<dynamic>
            ? json
                .map<PlacePrediction>(
                    (i) => PlacePrediction.fromJson(i as Map<String, dynamic>))
                .toList()
            : List.empty(),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<TripCost>> getRouteEstimatedCost(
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
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'origin_latitude': originLatitude,
      r'origin_longitude': originLongitude,
      r'destination_latitude': destinationLatitude,
      r'destination_longitude': destinationLongitude,
      r'service_type': serviceType,
      r'vehicle_type': vehicleType,
      r'passenger_count': passengerCount,
    };
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<TripCost>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/calculations/estimate-cost',
          queryParameters: queryParameters,
          data: _data,
          cancelToken: cancelToken,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<TripCost> _value;
    try {
      _value = ApiResponse<TripCost>.fromJson(
        _result.data!,
        (json) => TripCost.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<TripHistoryResponse>> getTripHistory(
    String token, {
    int perPage = 20,
    int page = 1,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'per_page': perPage,
      r'page': page,
    };
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<TripHistoryResponse>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/service-request/history',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<TripHistoryResponse> _value;
    try {
      _value = ApiResponse<TripHistoryResponse>.fromJson(
        _result.data!,
        (json) => TripHistoryResponse.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<DriverBalance>> getDriverCurrentBalance(
      String token) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<DriverBalance>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/driver/balance',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<DriverBalance> _value;
    try {
      _value = ApiResponse<DriverBalance>.fromJson(
        _result.data!,
        (json) => DriverBalance.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<UserRating>> getUserRating(String token) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{
      r'Accept': 'application/json',
      r'Authorization': token,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<UserRating>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          '/user/rating',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<UserRating> _value;
    try {
      _value = ApiResponse<UserRating>.fromJson(
        _result.data!,
        (json) => UserRating.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
