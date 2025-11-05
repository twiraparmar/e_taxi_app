import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/app/colors.dart';
import 'package:avees/gen/fonts.gen.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../gen/assets.gen.dart';

class LocationPermissionScreen extends StatelessWidget {
  final AppController appController = Get.find();

  LocationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 1,
            child: Image.asset(
              Assets.images.icLocationPermission.path,
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    locationPermissionTitle.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontFamily: FontFamily.manrope,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    locationPermissionMsg.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                      fontFamily: FontFamily.manrope,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 20,
              bottom: 20,
              left: 20,
              right: 20,
            ),
            child: ElevatedButton(
              onPressed: () async {
                if (await Permission.location.isPermanentlyDenied) {
                  openAppSettings();
                } else {
                  var permissionStatus = await Permission.location.request();
                  if (permissionStatus.isGranted) {
                    await appController.getLastKnownLocation();
                    var isDriver =
                        appController.loggedInUser?.activeAsDriver ?? false;
                    Get.offAllNamed(
                        isDriver ? AppRoute.driverHome : AppRoute.home);
                  } else {
                    showInfoSnackBar(
                        permissionError.tr, locationPermissionDenied.tr);
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  )),
              child: Text(
                locationPermissionBtn.tr,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontFamily.manrope,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
