import 'package:avees/gen/fonts.gen.dart';
import 'package:avees/ui/passenger/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../app/app_controller.dart';
import '../../../../app/app_routes.dart';
import '../../../../app/colors.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../strings/string_keys.dart';
import 'bottom_sheet_container_controller.dart';
import 'service_type.dart';
import 'sheet_child_view_type.dart';
import 'vehicle_type.dart';

class ServiceRequestConfigWidget extends StatelessWidget {
  final AppController appController = Get.find();
  final HomeController homeController = Get.find();
  final BottomSheetContainerController sheetContainerController = Get.find();

  ServiceRequestConfigWidget({super.key});

  @override
  Widget build(BuildContext context) {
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
        SizedBox(
          height: 10,
        ),
        Text(
          selectServiceType.tr,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            color: Colors.black,
            fontWeight: FontWeight.normal,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 10,
            bottom: 10,
          ),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.neural300,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Obx(
              () => Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: _buildButtonForFreeTab(),
                  ),
                  Expanded(
                    child: _buildButtonForStraightTab(),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Obx(
            () => appController.selectedServiceType == ServiceType.free
                ? getWidgetForFreeService()
                : getWidgetForStraightService(),
          ),
        ),
      ],
    );
  }

  Widget _buildButtonForFreeTab() {
    bool isSelected = ServiceType.free == appController.selectedServiceType;

    return GestureDetector(
      onTap: () {
        appController.onServiceTypeChanged(ServiceType.free);
        appController.onVehicleTypeChanged(VehicleType.moto);
      },
      child: Container(
        height: 35,
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary : Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Center(
          child: Text(
            free.tr,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColor.neural700,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButtonForStraightTab() {
    var serviceType = appController.selectedServiceType;
    bool isSelected = serviceType == ServiceType.straight ||
        serviceType == ServiceType.delivery;
    return GestureDetector(
      onTap: () {
        appController.fetchOriginAddress();
        appController.onServiceTypeChanged(ServiceType.straight);
        appController.onVehicleTypeChanged(VehicleType.moto);
        sheetContainerController.loadPlaceHistory();
      },
      child: Container(
        height: 35,
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary : Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Center(
          child: Text(
            straight.tr,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColor.neural700,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget getWidgetForFreeService() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildRideVehicleSelectionWidget(
                ServiceType.free, VehicleType.moto),
            SizedBox(
              width: 10,
            ),
            _buildRideVehicleSelectionWidget(
                ServiceType.free, VehicleType.auto),
          ],
        ),
        Visibility(
          visible: appController.selectedVehicleType == VehicleType.auto,
          child: Row(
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
                onPressed: sheetContainerController.decrementExtraPassenger,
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
                onPressed: sheetContainerController.incrementExtraPassenger,
                icon: Icon(Icons.add_circle),
                color: AppColor.primary,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 5,
            bottom: 10,
          ),
          child: ElevatedButton(
            onPressed: () async {
              sheetContainerController.sheetChildView.value =
                  SheetChildViewType.freeServiceSearch;
              sheetContainerController.onStartServiceSearching();
              var token = appController.getBearerToken();
              ServiceType serviceType = appController.selectedServiceType;
              VehicleType vehicleType = appController.selectedVehicleType;
              var passengerCount = (serviceType == ServiceType.delivery ||
                      vehicleType == VehicleType.moto)
                  ? 1
                  : sheetContainerController.extraPassengerCount + 1;
              var serviceRequest = await homeController
                  .createFreeServiceRequest(token, passengerCount, vehicleType);

              if (serviceRequest != null) {
                homeController.searchNearByDrivers();
              } else {
                sheetContainerController.onCancelServiceSearching(true);
              }
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                )),
            child: Text(
              requestService.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget getWidgetForStraightService() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildRideVehicleSelectionWidget(
                    ServiceType.straight, VehicleType.moto),
                SizedBox(
                  width: 10,
                ),
                _buildRideVehicleSelectionWidget(
                    ServiceType.straight, VehicleType.auto),
                SizedBox(
                  width: 10,
                ),
                _buildDeliveryVehicleSelectionWidget(
                    ServiceType.delivery, VehicleType.moto),
                SizedBox(
                  width: 10,
                ),
                _buildDeliveryVehicleSelectionWidget(
                    ServiceType.delivery, VehicleType.auto),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: GestureDetector(
            onTap: () async {
              var result = await Get.toNamed(AppRoute.addressSelection);
              if (result != null && result) {
                sheetContainerController.sheetChildView.value =
                    SheetChildViewType.straightServiceCostPreview;
              }
            },
            child: Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
              ),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColor.neural300,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Icon(
                        Icons.search,
                        color: AppColor.neural700,
                        size: 30,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        searchAddress.tr,
                        style: TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Obx(
          () => SliverList.builder(
            itemCount: sheetContainerController.predictions.value.length,
            itemBuilder: (context, index) {
              var prediction =
                  sheetContainerController.predictions.value[index];
              return GestureDetector(
                onTap: () {
                  appController.straightRideLocationHolder.destinationLatitude =
                      prediction.location.latitude;
                  appController.straightRideLocationHolder
                      .destinationLongitude = prediction.location.longitude;
                  appController.straightRideLocationHolder.destinationAddress =
                      prediction.formattedAddress;
                  if (appController.straightRideLocationHolder.isValueSet()) {
                    sheetContainerController.sheetChildView.value =
                        SheetChildViewType.straightServiceCostPreview;
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: 10,
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        Assets.svgs.icRecentHistory,
                        height: 30,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              prediction.displayName.text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              prediction.formattedAddress,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRideVehicleSelectionWidget(
      ServiceType service, VehicleType vehicle) {
    var isSelected = appController.selectedServiceType == service &&
        appController.selectedVehicleType == vehicle;
    return GestureDetector(
      onTap: () {
        _onSelectionChange(service, vehicle);
      },
      child: Container(
        width: 100,
        height: 120,
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: isSelected ? AppColor.primary400alpha10 : Colors.white,
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
            border: Border.all(
              color: isSelected ? AppColor.primary400 : AppColor.neural300,
              width: 2,
            )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(5),
              child: Image.asset(
                vehicle == VehicleType.moto
                    ? Assets.images.icMoto.path
                    : Assets.images.icAuto.path,
                height: 50,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Flexible(
              child: Text(
                vehicle == VehicleType.moto ? motoTrip.tr : autoTrip.tr,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryVehicleSelectionWidget(
      ServiceType service, VehicleType vehicle) {
    var isSelected = appController.selectedServiceType == service &&
        appController.selectedVehicleType == vehicle;
    return GestureDetector(
      onTap: () {
        _onSelectionChange(service, vehicle);
      },
      child: Container(
        width: 100,
        height: 120,
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: isSelected ? AppColor.primary400alpha10 : Colors.white,
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
            border: Border.all(
              color: isSelected ? AppColor.primary400 : AppColor.neural300,
              width: 2,
            )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(5),
              child: Image.asset(
                vehicle == VehicleType.moto
                    ? Assets.images.icMotoDelivery.path
                    : Assets.images.icAutoDelivery.path,
                height: 50,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Flexible(
              child: Text(
                vehicle == VehicleType.moto ? motoShipping.tr : autoShipping.tr,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onSelectionChange(ServiceType service, VehicleType vehicle) {
    appController.onServiceTypeChanged(service);
    appController.onVehicleTypeChanged(vehicle);
    sheetContainerController.resetExtraPassengerCount();
  }
}
