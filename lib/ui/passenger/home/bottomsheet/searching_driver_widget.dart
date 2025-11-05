import 'package:avees/app/app_controller.dart';
import 'package:avees/app/colors.dart';
import 'package:avees/ui/passenger/home/home_controller.dart';
import 'package:avees/ui/passenger/payment_method/payment_method.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../strings/string_keys.dart';
import 'bottom_sheet_container_controller.dart';

class FreeServiceSearchWidget extends StatelessWidget {
  final AppController appController = Get.find();
  final HomeController homeController = Get.find();
  final BottomSheetContainerController sheetContainerController = Get.find();

  FreeServiceSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 25,
            bottom: 20,
          ),
          child: Text(
            tripSearchTitle.tr,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Obx(
          () => LinearProgressIndicator(
            value: sheetContainerController.searchProgress,
            minHeight: 10,
            borderRadius: BorderRadius.all(Radius.circular(10)),
            backgroundColor: AppColor.neural300,
            color: AppColor.primary,
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeController.nearByDrivers.isEmpty,
            child: Padding(
              padding: EdgeInsets.only(
                top: 15,
                bottom: 10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          freeService.tr,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          freeServiceInfo.tr,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Image.asset(
                    Assets.images.icSearchingDriver.path,
                    height: 100,
                  ),
                ],
              ),
            ),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeController.nearByDrivers.isEmpty,
            child: Row(
              children: [
                SvgPicture.asset(
                  sheetContainerController.getSelectedPaymentMethod() ==
                          PaymentMethod.cash
                      ? Assets.svgs.icMoney
                      : Assets.svgs.icQrPay,
                  height: 30,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  sheetContainerController.getSelectedPaymentMethod() ==
                          PaymentMethod.cash
                      ? paymentMethodCash.tr
                      : paymentMethodQr.tr,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 10,
            bottom: 10,
          ),
          child: ElevatedButton(
            onPressed: () async {
              homeController.cancelTripSearchByUser();
              var updateView = homeController.activeRequest.value == null;
              sheetContainerController.onCancelServiceSearching(updateView);
              homeController.cancelDriverSearch();
              homeController.stopListeningActiveRequest();
              homeController.stopListeningForMessages();
              appController.resumeNearByDriverFetching();
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.neural300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                )),
            child: Text(
              cancelTrip.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColor.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class StraightServiceSearchWidget extends StatelessWidget {
  final AppController appController = Get.find();
  final HomeController homeController = Get.find();
  final BottomSheetContainerController sheetContainerController = Get.find();

  StraightServiceSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 25,
            bottom: 20,
          ),
          child: Text(
            tripSearchTitle.tr,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Obx(
          () => LinearProgressIndicator(
            value: sheetContainerController.searchProgress,
            minHeight: 10,
            borderRadius: BorderRadius.all(Radius.circular(10)),
            backgroundColor: AppColor.neural300,
            color: AppColor.primary,
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeController.nearByDrivers.isEmpty,
            child: Padding(
              padding: EdgeInsets.only(
                top: 15,
                bottom: 10,
              ),
              child: Text(
                straightService.tr,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeController.nearByDrivers.isEmpty,
            child: _buildAddressWidget(),
          ),
        ),
        Obx(
          () => Visibility(
            visible: homeController.nearByDrivers.isEmpty,
            child: Padding(
              padding: EdgeInsets.only(
                top: 10,
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    sheetContainerController.getSelectedPaymentMethod() ==
                            PaymentMethod.cash
                        ? Assets.svgs.icMoney
                        : Assets.svgs.icQrPay,
                    height: 30,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Text(
                      sheetContainerController.getSelectedPaymentMethod() ==
                              PaymentMethod.cash
                          ? paymentMethodCash.tr
                          : paymentMethodQr.tr,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Obx(() {
                    if (sheetContainerController
                        .isLoadingCostEstimation.value) {
                      return CircularProgressIndicator(
                        valueColor:
                            AlwaysStoppedAnimation<Color>(AppColor.primary),
                      );
                    } else {
                      return Text(
                        "BS ${sheetContainerController.estimatedTripCost.value}",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }
                  }),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 10,
            bottom: 10,
          ),
          child: ElevatedButton(
            onPressed: () {
              homeController.cancelTripSearchByUser();
              var updateView = homeController.activeRequest.value == null;
              sheetContainerController.onCancelServiceSearching(updateView);
              homeController.cancelDriverSearch();
              homeController.stopListeningActiveRequest();
              homeController.stopListeningForMessages();
              appController.resumeNearByDriverFetching();
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.neural300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                )),
            child: Text(
              cancelTrip.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColor.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddressWidget() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 0,
              ),
              child: Container(
                height: 15,
                width: 15,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.orange, width: 2),
                ),
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: Text(
                originDistance.trArgs([""]),
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
        IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 0,
                  left: 6,
                  right: 6,
                ),
                child: Container(
                  width: 3,
                  color: Colors.orange,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 5,
                    bottom: 15,
                    left: 5,
                  ),
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 10,
                      right: 10,
                      top: 5,
                      bottom: 5,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColor.neural300,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "${appController.straightRideLocationHolder.originAddress}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColor.neural1000,
                        fontWeight: FontWeight.normal,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 0,
              ),
              child: Container(
                height: 15,
                width: 15,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.orange,
                ),
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: Text(
                destinationDistance.trArgs([""]),
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 0,
              ),
              child: SizedBox(
                height: 15,
                width: 15,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(
                  left: 10,
                  right: 10,
                  top: 5,
                  bottom: 5,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColor.neural300,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                    "${appController.straightRideLocationHolder.destinationAddress}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColor.neural1000,
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                    )),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
