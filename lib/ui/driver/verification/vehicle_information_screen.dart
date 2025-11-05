import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/driver/vehicle_selection/driver_vehicle_selection_controller.dart';
import 'package:avees/ui/driver/verification/driver_verification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';

class VehicleInformationScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final DriverVerificationController controller = Get.find();
  final DriverVehicleSelectionController selectionController = Get.find();

  VehicleInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.sizeOf(context).width;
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
              vehicleInformation.tr,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              brand.tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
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
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  hintText: selectVehicleBrand.tr,
                ),
                keyboardType: TextInputType.name,
                controller: controller.vehicleBMCController,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              licensePlateNumber.tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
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
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  hintText: licensePlateNumberHint.tr,
                ),
                keyboardType: TextInputType.name,
                controller: controller.carNumberPlateController,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              vehicleManufactureYear.tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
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
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  hintText: vehicleManufactureYearHint.tr,
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: controller.vehicleManufactureYearController,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Obx(
              () => GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoute.vehiclePhoto);
                },
                child: buildVerificationItem(vehiclePhoto.tr,
                    controller.vehiclePhotoVerificationStatus.value),
              ),
            ),
            Expanded(child: Container()),
            Padding(
              padding: EdgeInsets.only(
                top: 20,
                bottom: 20,
              ),
              child: ElevatedButton(
                onPressed: controller.updateVehicleInformation,
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )),
                child: Text(
                  accept.tr,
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

  Widget buildVerificationItem(String title, bool isVerified) {
    return Container(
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
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: 10,
                right: 10,
              ),
              child: Text(
                title,
                maxLines: 2,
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
          Visibility(
            visible: isVerified,
            child: Padding(
              padding: EdgeInsets.only(
                right: 5,
              ),
              child: SvgPicture.asset(
                Assets.svgs.icGreenCheck,
                height: 20,
              ),
            ),
          ),
          SvgPicture.asset(
            Assets.svgs.icCaretRight,
            width: 24,
            colorFilter: const ColorFilter.mode(
              AppColor.secondary,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }
}
