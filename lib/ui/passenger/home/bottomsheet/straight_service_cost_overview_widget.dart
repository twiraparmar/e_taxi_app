import 'package:avees/app/app_controller.dart';
import 'package:avees/ui/passenger/home/bottomsheet/bottom_sheet_container_controller.dart';
import 'package:avees/ui/passenger/home/home_controller.dart';
import 'package:avees/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../app/colors.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/fonts.gen.dart';
import '../../../../strings/string_keys.dart';
import '../../payment_method/payment_method.dart';
import 'service_type.dart';
import 'sheet_child_view_type.dart';
import 'vehicle_type.dart';

class StraightServiceCostOverviewWidget extends StatelessWidget {
  final AppController appController = Get.find();
  final HomeController homeController = Get.find();
  final BottomSheetContainerController sheetContainerController = Get.find();

  StraightServiceCostOverviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Log().d("StraightServiceCostOverviewWidget >> fetching route cost");
      _fetchEstimatedRouteCost();
    });
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Obx(
          () => Visibility(
            visible: sheetContainerController.topHandleVisibility.value,
            child: Padding(
              padding: EdgeInsets.only(
                top: 10,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColor.neural300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          hello.trArgs([appController.loggedInUser?.firstName ?? ""]),
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          whereAreYouGoing.tr,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14,
            color: Colors.black,
            fontWeight: FontWeight.normal,
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 10,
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
                _buildAddressWidget(),
                Visibility(
                  visible: appController.selectedServiceType !=
                          ServiceType.delivery &&
                      appController.selectedVehicleType == VehicleType.auto &&
                      !sheetContainerController.isSearchingForDriver,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          addExtraPassenger.tr,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: FontFamily.manrope,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          sheetContainerController.decrementExtraPassenger();
                          await _fetchEstimatedRouteCost();
                        },
                        icon: Icon(Icons.remove_circle_outline),
                        color: AppColor.neural700,
                      ),
                      Obx(
                        () => Text(
                          "${sheetContainerController.extraPassengerCount}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: FontFamily.manrope,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          sheetContainerController.incrementExtraPassenger();
                          await _fetchEstimatedRouteCost();
                        },
                        icon: Icon(Icons.add_circle),
                        color: AppColor.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 5,
            bottom: 5,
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
                if (sheetContainerController.isLoadingCostEstimation.value) {
                  return CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(AppColor.primary),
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
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  sheetContainerController.sheetChildView.value =
                      SheetChildViewType.requestView;
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.neural300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )),
                child: Text(
                  cancel.tr,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColor.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (sheetContainerController.isLoadingCostEstimation.value) {
                    return;
                  }
                  _startStraightServiceSearch();
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )),
                child: Text(
                  orderNow.tr,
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
        SizedBox(
          height: 5,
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

  Future<void> _startStraightServiceSearch() async {
    sheetContainerController.sheetChildView.value =
        SheetChildViewType.straightServiceSearch;
    sheetContainerController.onStartServiceSearching();
    ServiceType serviceType = appController.selectedServiceType;
    VehicleType vehicleType = appController.selectedVehicleType;
    var passengerCount =
        (serviceType == ServiceType.delivery || vehicleType == VehicleType.moto)
            ? 1
            : sheetContainerController.extraPassengerCount + 1;

    var serviceRequest = await homeController.createStraightServiceRequest(
      appController.getBearerToken(),
      passengerCount,
      sheetContainerController.estimatedTripCost.value,
      appController.straightRideLocationHolder,
      serviceType,
      vehicleType,
    );

    if (serviceRequest != null) {
      homeController.searchNearByDrivers();
    } else {
      sheetContainerController.onCancelServiceSearching(true);
    }
  }

  Future<void> _fetchEstimatedRouteCost() async {
    var token = appController.getBearerToken();
    Log().d(
        "Fetching estimated route cost for straight service ${appController.straightRideLocationHolder}");
    double originLatitude =
        appController.straightRideLocationHolder.originLatitude!;
    double originLongitude =
        appController.straightRideLocationHolder.originLongitude!;
    double destinationLatitude =
        appController.straightRideLocationHolder.destinationLatitude!;
    double destinationLongitude =
        appController.straightRideLocationHolder.destinationLongitude!;
    var vehicleType = appController.selectedVehicleType.name;
    String serviceType = ServiceType.delivery.name;
    if (appController.selectedServiceType == ServiceType.free ||
        appController.selectedServiceType == ServiceType.straight) {
      serviceType = "ride";
    }
    var passengerCount = (serviceType == ServiceType.delivery.name ||
            vehicleType == VehicleType.moto.name)
        ? 1
        : sheetContainerController.extraPassengerCount + 1;
    await sheetContainerController.fetchRouteEstimatedCost(
      token,
      originLatitude,
      originLongitude,
      destinationLatitude,
      destinationLongitude,
      serviceType,
      vehicleType,
      passengerCount,
    );
  }
}
