import 'package:avees/app/app_routes.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/driver/verification/driver_verification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';

class DriverVerificationListScreen extends StatelessWidget {
  final DriverVerificationController controller =
      Get.put(DriverVerificationController());

  DriverVerificationListScreen({super.key});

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
              verification.tr,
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
              verificationMsg.tr,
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
                onTap: () {
                  Get.toNamed(AppRoute.driverBasicInfo);
                },
                child: buildVerificationItem(basicInformation.tr,
                    controller.basicInfoVerificationStatus.value),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Obx(
              () => GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoute.drivingLicenseInfo);
                },
                child: buildVerificationItem(drivingLicense.tr,
                    controller.drivingLicenseVerificationStatus.value),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Obx(
              () => GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoute.vehicleInformation);
                },
                child: buildVerificationItem(vehicleInformation.tr,
                    controller.vehicleInformationVerificationStatus.value),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Obx(
              () => GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoute.soatInformation);
                },
                child:
                    buildVerificationItem(soat.tr, controller.soatStatus.value),
              ),
            ),
            Expanded(child: Container()),
            Padding(
              padding: EdgeInsets.only(
                top: 20,
                bottom: 20,
              ),
              child: Obx(
                () => controller.isLoadingDriverInfo.value
                    ? Center(
                        child: SizedBox(
                          height: 60,
                          width: 60,
                          child: CircularProgressIndicator(
                            color: AppColor.primary,
                          ),
                        ),
                      )
                    : ElevatedButton(
                        onPressed: !_isReadyToConfirm()
                            ? null
                            : controller.confirmSubmission,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: _isReadyToConfirm()
                                ? AppColor.primary
                                : AppColor.neural300,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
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

  bool _isReadyToConfirm() {
    return controller.basicInfoVerificationStatus.value &&
        controller.drivingLicenseVerificationStatus.value &&
        controller.vehicleInformationVerificationStatus.value;
  }
}
