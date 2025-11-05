import 'package:avees/app/app_controller.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/colors.dart';
import '../../gen/assets.gen.dart';
import '../passenger/home/bottomsheet/vehicle_type.dart';

class NoDriverFound extends StatelessWidget {
  final AppController appController = Get.find();
  final VoidCallback? onPressed;

  NoDriverFound({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
          ),
          child: Card(
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    appController.selectedVehicleType.name ==
                            VehicleType.moto.name
                        ? Assets.images.imgNoBike.path
                        : Assets.images.imgNoCar.path,
                    height: 130,
                  ),
                  Text(
                    appController.selectedVehicleType.name ==
                            VehicleType.moto.name
                        ? noMotoDriverMsg.tr
                        : noAutoDriverMsg.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    noDriverCommonMsg.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  ElevatedButton(
                    onPressed: onPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                    child: Text(
                      retryRequest.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
