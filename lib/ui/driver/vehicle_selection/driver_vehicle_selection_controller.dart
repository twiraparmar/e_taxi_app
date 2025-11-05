import 'package:avees/ui/passenger/home/bottomsheet/vehicle_type.dart';
import 'package:avees/utils/shared_preference_utils.dart';
import 'package:get/get.dart';

class DriverVehicleSelectionController extends GetxController {
  final _vehicleType = VehicleType.moto.obs;

  get vehicleType => _vehicleType;

  @override
  void onInit() {
    super.onInit();
    _vehicleType.value =
        SharedPreferenceService.instance.getDriverVehicleType();
  }

  Future<void> onChangeVehicleType(VehicleType type) async {
    _vehicleType.value = type;
    await SharedPreferenceService.instance.setDriverVehicleType(type);
  }
}
