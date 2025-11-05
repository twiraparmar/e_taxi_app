import 'package:avees/app/app_routes.dart';
import 'package:avees/data/repository/response_models/service_request_model.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/driver/service_summary/service_summary_controller.dart';
import 'package:avees/ui/passenger/home/bottomsheet/service_type.dart';
import 'package:avees/ui/passenger/home/bottomsheet/vehicle_type.dart';
import 'package:avees/ui/passenger/payment_method/payment_method.dart';
import 'package:avees/utils/dialog_utils.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_controller.dart';
import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/fonts.gen.dart';
import '../../../utils/logger.dart';
import '../home/driver_home_controller.dart';

class ServiceSummaryScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final DriverHomeController homeController = Get.find();
  final ServiceSummaryController controller =
      Get.put(ServiceSummaryController());

  ServiceSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var serviceRequest = Get.arguments as ServiceRequest;
    var paymentMethod =
        serviceRequest.paymentMethod == PaymentMethod.cash.name ? "Cash" : "QR";
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {},
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 15,
              right: 15,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  serviceSummary.tr,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Expanded(
                  child: ListView(
                    children: [
                      Card(
                        elevation: 0,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            side: BorderSide(color: AppColor.neural300),
                            borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 20,
                            bottom: 20,
                            left: 15,
                            right: 15,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                totalToBeCollected.trArgs([paymentMethod]),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                "BS ${serviceRequest.totalCost}",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  color: AppColor.primary,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Card(
                        elevation: 0,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            side: BorderSide(color: AppColor.neural300),
                            borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 20,
                            bottom: 20,
                            left: 15,
                            right: 15,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                addressDetails.tr,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              _buildAddressWidget(serviceRequest),
                            ],
                          ),
                        ),
                      ),
                      _buildServiceTypeWidget(serviceRequest),
                      _buildTariffWidget(serviceRequest),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 10,
                    bottom: 10,
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Get.bottomSheet(_buildReviewBottomSheet(serviceRequest),
                          isDismissible: false);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                    child: Text(
                      closeService.tr,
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
        ),
      ),
    );
  }

  Widget _buildAddressWidget(ServiceRequest data) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 15,
                    width: 15,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.orange, width: 2),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: 3,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: 5,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: 10,
                  ),
                  child: RichText(
                    textAlign: TextAlign.start,
                    text: TextSpan(
                      text: originDistance.trArgs([""]),
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      children: [
                        TextSpan(
                          text: " ${data.pickupAddress}",
                          style: TextStyle(
                            color: AppColor.neural800,
                            fontWeight: FontWeight.normal,
                            fontSize: 15,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 15,
              width: 15,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange,
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                  text: destinationDistance.trArgs([""]),
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  children: [
                    TextSpan(
                      text: " ${data.dropOffAddress}",
                      style: TextStyle(
                        color: AppColor.neural800,
                        fontWeight: FontWeight.normal,
                        fontSize: 15,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceTypeWidget(ServiceRequest data) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColor.neural300),
          borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: EdgeInsets.only(
          top: 20,
          bottom: 20,
          left: 15,
          right: 15,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              typeOfService.tr,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  passenger.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Text(
                  data.customerName ?? "",
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  passengerRating.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      "4.5",
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColor.neural800,
                        fontFamily: FontFamily.manrope,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 16,
                    )
                  ],
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  typeOfService.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Text(
                  data.requestType == ServiceType.free.name
                      ? free.tr
                      : straight.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  typeOfVehicle.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Text(
                  data.serviceType == VehicleType.moto.name
                      ? motoTrip.tr
                      : autoTrip.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  paymentMethod.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Text(
                  data.paymentMethod == PaymentMethod.cash.name
                      ? paymentMethodCash.tr
                      : paymentMethodQr.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  estimatedAmount.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Text(
                  "BS ${data.totalCost}",
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTariffWidget(ServiceRequest data) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColor.neural300),
          borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: EdgeInsets.only(
          top: 20,
          bottom: 20,
          left: 15,
          right: 15,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              tariffDetails.tr,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  estimatedAmount.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Text(
                  "BS ${data.totalCost}",
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  amountToPay.tr,
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                ),
                Text(
                  "BS ${data.totalCost}",
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewBottomSheet(ServiceRequest data) {
    return Card(
      child: Padding(
        padding: EdgeInsets.only(
          left: 15,
          right: 15,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 25,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CachedNetworkImage(
                      height: 60,
                      width: 60,
                      imageUrl: "${data.customerPhoto}",
                      imageBuilder: (context, imageProvider) => Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(60),
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) {
                        Log().d("Error $error");
                        return Image.asset(
                            Assets.images.icUserPlaceholder.path);
                      },
                    ),
                    const SizedBox(width: 5),
                    // User details
                    Expanded(
                      child: Text(
                        "${data.customerName}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                          fontFamily: FontFamily.manrope,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                rateYourPassenger.tr,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                  fontFamily: FontFamily.manrope,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              RatingBar(
                filledIcon: Icons.star,
                emptyIcon: Icons.star,
                filledColor: AppColor.primary,
                emptyColor: AppColor.neural800,
                alignment: Alignment.center,
                onRatingChanged: (value) {
                  controller.rating = value;
                },
                initialRating: 0,
                maxRating: 5,
                size: 48,
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 10,
                  bottom: 10,
                ),
                child: ElevatedButton(
                  onPressed: () async {
                    showLoadingDialog();
                    var apiRequestTask = await controller.completeTheTrip(
                        appController.getBearerToken(), data.id);
                    dismissDialog();
                    if (apiRequestTask.isSuccessful) {
                      homeController.fetchCurrentBalance();
                      if (appController.isServiceStarted.value) {
                        Log().d("Previous trip completed, starting new service");
                        homeController.startService(appController);
                      }
                      Get.until(
                          (route) => Get.currentRoute == AppRoute.driverHome);
                    } else {
                      showErrorSnackBar(errorFailed.tr, "Please try again");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                  child: Text(
                    send.tr,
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
      ),
    );
  }
}
