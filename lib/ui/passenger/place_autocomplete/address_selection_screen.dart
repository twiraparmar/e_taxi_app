import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/app/colors.dart';
import 'package:avees/data/repository/response_models/autocomplete_place_model.dart';
import 'package:avees/ui/passenger/place_autocomplete/address_selection_controller.dart';
import 'package:avees/utils/functions_utils.dart';
import 'package:avees/utils/logger.dart';
import 'package:avees/utils/place_history_manager.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import '../../../strings/string_keys.dart';

class AddressSelectionScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final AddressSelectionController controller =
      Get.put(AddressSelectionController());
  final PlaceHistoryManager _historyManager = PlaceHistoryManager();

  AddressSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      var originAddress = controller.originAddressController.text;
      if (originAddress.isEmpty &&
          appController.straightRideLocationHolder.originAddress != null) {
        controller.originAddressController.text =
            appController.straightRideLocationHolder.originAddress!;
      }
    });
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          bottom: 10,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              yourTrip.tr,
              style: TextStyle(
                fontSize: 20,
                color: AppColor.neural1000,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            _buildAddressWidget(),
            SizedBox(
              height: 15,
            ),
            ElevatedButton(
              onPressed: () async {
                var currentLocation = appController.currentPosition.value;
                Log().d("Current Location: $currentLocation");
                hideSoftKeyBoard();
                var result = await Get.toNamed(AppRoute.locationPicker,
                    arguments: currentLocation);
                if (result is Map) {
                  if (controller.isOriginSelected) {
                    controller.originAddressController.text = result['address'];
                    appController.straightRideLocationHolder.originLatitude =
                        result['latitude'];
                    appController.straightRideLocationHolder.originLongitude =
                        result['longitude'];
                    appController.straightRideLocationHolder.originAddress =
                        result['address'];
                  } else {
                    controller.destinationAddressController.text =
                        result['address'];
                    appController.straightRideLocationHolder
                        .destinationLatitude = result['latitude'];
                    appController.straightRideLocationHolder
                        .destinationLongitude = result['longitude'];
                    appController.straightRideLocationHolder
                        .destinationAddress = result['address'];
                  }
                }
              },
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.disabled)) {
                    return AppColor.neural300; // Disabled state color
                  }
                  return AppColor.primary; // Normal state color
                }),
                padding: WidgetStateProperty.all(
                  EdgeInsets.only(
                    top: 7.5,
                    bottom: 7.5,
                  ),
                ),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    Assets.svgs.icLocationPin,
                    height: 24,
                    colorFilter:
                        ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    selectOnMap.tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Obx(
              () => Visibility(
                visible: controller.isPlaceSearching.value,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 5,
                  ),
                  child: LinearProgressIndicator(
                    color: AppColor.primary,
                    value: controller.searchProgress.value,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 10,
                  bottom: 10,
                ),
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.suggestedPlaces.length,
                    itemBuilder: (context, index) {
                      var suggestedPlace = controller.suggestedPlaces[index];
                      return _buildPlacePredictionWidget(suggestedPlace);
                    },
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                hideSoftKeyBoard();
                if (appController.straightRideLocationHolder.isValueSet()) {
                  Log().d("AddressSelectionScreen >> Confirming ${appController.straightRideLocationHolder}");
                  Get.back(result: true);
                } else {
                  showErrorSnackBar(
                      errorFailed.tr, "Please select origin and destination");
                }
              },
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.disabled)) {
                    return AppColor.neural300; // Disabled state color
                  }
                  return AppColor.primary; // Normal state color
                }),
                padding: WidgetStateProperty.all(
                  EdgeInsets.only(
                    top: 7.5,
                    bottom: 7.5,
                  ),
                ),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              child: Text(
                continueTxt.tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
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
                originPointA.tr,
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
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColor.neural300,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      controller: controller.originAddressController,
                      focusNode: controller.focusNodeOrigin,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(
                          left: 10,
                          right: 10,
                        ),
                      ),
                      onChanged: (text) async {
                        await controller.performPlaceSearch();
                      },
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
                destinationPointB.tr,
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
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColor.neural300,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  controller: controller.destinationAddressController,
                  focusNode: controller.focusNodeDestination,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.only(
                      left: 10,
                      right: 10,
                    ),
                  ),
                  onChanged: (text) async {
                    await controller.performPlaceSearch();
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPlacePredictionWidget(PlacePrediction prediction) {
    return GestureDetector(
      onTap: () {
        Log().d("_buildPlacePredictionWidget >> selected prediction: $prediction for origin ${controller.isOriginSelected}");
        hideSoftKeyBoard();
        if (controller.isOriginSelected) {
          controller.originAddressController.text = prediction.displayName.text;
          appController.straightRideLocationHolder.originLatitude =
              prediction.location.latitude;
          appController.straightRideLocationHolder.originLongitude =
              prediction.location.longitude;
          appController.straightRideLocationHolder.originAddress =
              prediction.formattedAddress;
        } else {
          controller.destinationAddressController.text =
              prediction.displayName.text;
          appController.straightRideLocationHolder.destinationLatitude =
              prediction.location.latitude;
          appController.straightRideLocationHolder.destinationLongitude =
              prediction.location.longitude;
          appController.straightRideLocationHolder.destinationAddress =
              prediction.formattedAddress;
        }
        _historyManager.addToHistory(prediction);
      },
      child: Padding(
        padding: EdgeInsets.only(
          bottom: 10,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    prediction.formattedAddress,
                    maxLines: 2,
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
  }
}
