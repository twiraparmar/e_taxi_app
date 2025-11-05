import 'package:avees/app/app_routes.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/passenger/home/bottomsheet/vehicle_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';
import 'driver_vehicle_selection_controller.dart';

class DriverVehicleSelectionScreen extends StatelessWidget {
  final DriverVehicleSelectionController controller =
      Get.put(DriverVehicleSelectionController());

  DriverVehicleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Container(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              selectYourVehicle.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              chooseHowYouWantToWork.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Obx(
              () => GestureDetector(
                onTap: () async {
                  await controller.onChangeVehicleType(VehicleType.moto);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.fromBorderSide(
                      BorderSide(
                        color: AppColor.neural300,
                        width: 2.0,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image.asset(
                        Assets.images.icMoto.path,
                        width: 50,
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 10,
                            right: 10,
                          ),
                          child: Text(
                            motoDriver.tr,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColor.neural800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SvgPicture.asset(
                        controller.vehicleType.value == VehicleType.moto
                            ? Assets.svgs.icGreenCheck
                            : Assets.svgs.icUncheckedCircle,
                        height: 24,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Obx(
              () => GestureDetector(
                onTap: () async {
                  await controller.onChangeVehicleType(VehicleType.auto);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.fromBorderSide(
                      BorderSide(
                        color: AppColor.neural300,
                        width: 2.0,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image.asset(
                        Assets.images.icAuto.path,
                        width: 50,
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 10,
                            right: 10,
                          ),
                          child: Text(
                            autoDriver.tr,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColor.neural800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SvgPicture.asset(
                        controller.vehicleType.value == VehicleType.auto
                            ? Assets.svgs.icGreenCheck
                            : Assets.svgs.icUncheckedCircle,
                        height: 24,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: 20,
                bottom: 20,
                left: 10,
                right: 10,
              ),
              child: ElevatedButton(
                onPressed: () {
                  Get.toNamed(AppRoute.driverInfoVerificationList);
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )),
                child: Text(
                  continueTxt.tr,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
