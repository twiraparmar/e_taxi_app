import 'package:avees/ui/passenger/home/bottomsheet/vehicle_type.dart';
import 'package:avees/ui/passenger/payment_method/payment_method.dart';
import 'package:get_storage/get_storage.dart';

final class SharedPreferenceService {
  late final GetStorage _appStorage;

  GetStorage get preference => _appStorage;

  SharedPreferenceService._internal() {
    _appStorage = GetStorage(keyStorageName);
  }

  static final SharedPreferenceService instance =
      SharedPreferenceService._internal();

  Future<void> setCurrentUser(Map<String, dynamic> userJson) async {
    return await _appStorage.write(keyCurrentUser, userJson);
  }

  Map<String, dynamic>? getCurrentUser() {
    return _appStorage.read(keyCurrentUser);
  }

  Future<void> setToken(String token) async {
    return await _appStorage.write(keyAccessToken, token);
  }

  String? getToken() {
    return _appStorage.read(keyAccessToken);
  }

  Future<void> setPaymentMethod(PaymentMethod method) async {
    return await _appStorage.write(keySelectedPaymentMethod, method.name);
  }

  PaymentMethod getPaymentMethod() {
    var method = _appStorage.read(keySelectedPaymentMethod);
    return PaymentMethod.values
        .firstWhere((e) => e.name == method, orElse: () => PaymentMethod.cash);
  }

  Future<void> setDriverVehicleType(VehicleType type) async {
    return await _appStorage.write(keyDriverVehicleType, type.name);
  }

  VehicleType getDriverVehicleType() {
    var method = _appStorage.read(keyDriverVehicleType);
    return VehicleType.values
        .firstWhere((e) => e.name == method, orElse: () => VehicleType.moto);
  }

  Future<void> clearUserData() async {
    await _appStorage.remove(keyCurrentUser);
    await _appStorage.remove(keyAccessToken);
  }
}

const String keyStorageName = "app_storage";
const String keyCurrentUser = "current_user";
const String keyAccessToken = "access_token";
const String keySelectedPaymentMethod = "selected_payment_method";
const String keyDriverVehicleType = "driver_vehicle_type";
const String keyPlaceHistory = 'place_history';
