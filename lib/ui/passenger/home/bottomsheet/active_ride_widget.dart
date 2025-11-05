import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/app/colors.dart';
import 'package:avees/ui/common/chat/in_ride_chat_controller.dart';
import 'package:avees/ui/passenger/home/bottomsheet/service_type.dart';
import 'package:avees/ui/passenger/home/home_controller.dart';
import 'package:avees/utils/functions_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../gen/fonts.gen.dart';
import '../../../../strings/string_keys.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../../utils/logger.dart';
import '../../../../utils/snackbar_utils.dart';
import '../../payment_method/payment_method.dart';
import 'bottom_sheet_container_controller.dart';

class ActiveRideWidget extends StatelessWidget {
  final AppController appController = Get.find();
  final HomeController homeController = Get.find();
  final BottomSheetContainerController sheetContainerController = Get.find();
  final InRideChatController chatController = Get.put(InRideChatController());

  ActiveRideWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var data = homeController.activeRequest.value ?? {};
      return SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 25,
                bottom: 10,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CachedNetworkImage(
                    height: 60,
                    width: 60,
                    imageUrl: "${data['driverPhoto']}",
                    imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(60),
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) => CircularProgressIndicator(),
                    errorWidget: (context, url, error) {
                      Log().d("Error $error");
                      return Image.asset(Assets.images.icUserPlaceholder.path);
                    },
                  ),
                  const SizedBox(width: 5),
                  // User details
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: "${data['driverName']}  ",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                              fontFamily: FontFamily.manrope,
                            ),
                            children: [
                              TextSpan(
                                text: getStatusTextMsg(data['status'] ?? ""),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black87,
                                  fontFamily: FontFamily.manrope,
                                ),
                              )
                            ],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              "${data['driverRating']}",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                fontFamily: FontFamily.manrope,
                                fontWeight: FontWeight.bold,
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
                  ),
                  Obx(
                    () => Visibility(
                      visible: hasUnSeenMessage.value,
                      child: GestureDetector(
                        onTap: () {
                          chatController.authUserId.value =
                              appController.loggedInUser?.firebaseUid ?? "";
                          chatController.receiverName.value =
                              data['driverName'] ?? "";
                          chatController.receiverFUid.value =
                              data['driverId'] ?? "";
                          chatController.receiverPhoneNumber.value =
                              data['driverPhoneNumber'] ?? "";
                          chatController.receiverPhotoUrl.value =
                              data['driverPhoto'] ?? "";
                          chatController.receiverSubtitle.value =
                              data['vehicleNumber'] ?? "";
                          Get.toNamed(AppRoute.inRideChat);
                        },
                        child: Badge(
                          backgroundColor: Colors.red,
                          label: null,
                          smallSize: 15,
                          child: Padding(
                            padding: EdgeInsets.all(5),
                            child: SvgPicture.asset(Assets.svgs.icChatBlue),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "${data['vehicleModel']}",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontFamily: FontFamily.manrope,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Card(
                  color: AppColor.primary100,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)),
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Center(
                      child: Text(
                        "${data['vehicleNumber']}",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          fontFamily: FontFamily.manrope,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
              ),
              child: Card(
                color: AppColor.neuralAlpha10,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5)),
                child: Padding(
                  padding: EdgeInsets.all(5),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          travelCode.tr,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColor.neural1000,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5)),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 8,
                            bottom: 8,
                            left: 12,
                            right: 12,
                          ),
                          child: Center(
                            child: Text(
                              "${data['code']}"[0],
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5)),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 8,
                            bottom: 8,
                            left: 12,
                            right: 12,
                          ),
                          child: Center(
                            child: Text(
                              "${data['code']}"[1],
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5)),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 8,
                            bottom: 8,
                            left: 12,
                            right: 12,
                          ),
                          child: Center(
                            child: Text(
                              "${data['code']}"[2],
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5)),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 8,
                            bottom: 8,
                            left: 12,
                            right: 12,
                          ),
                          child: Center(
                            child: Text(
                              "${data['code']}"[3],
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            _buildAddressWidget(data),
            _buildTripTypeWidget(data),
            _buildCostWidget(data),
            Visibility(
              visible: data['status'] == 'taken',
              child: _buildContactWidget(data),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildTripTypeWidget(Map<String, dynamic> data) {
    String serviceType = data['serviceType'] ?? "free";
    String payment = data['paymentMethod'] ?? "cash";
    String status = data['status'] ?? "pending";
    return Visibility(
      visible: status == 'taken' || status == 'started',
      child: Padding(
        padding: EdgeInsets.only(
          top: 10,
          bottom: 20,
        ),
        child: Row(
          children: [
            Visibility(
              visible: serviceType.toLowerCase() == ServiceType.free.name,
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: SvgPicture.asset(
                  Assets.svgs.icActiveFreeRide,
                  width: 25,
                ),
              ),
            ),
            Visibility(
              visible: serviceType.toLowerCase() == ServiceType.free.name,
              child: Expanded(
                child: Text(
                  freeService.tr,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontFamily: FontFamily.manrope,
                  ),
                ),
              ),
            ),
            SvgPicture.asset(
              payment.toLowerCase() == PaymentMethod.cash.name
                  ? Assets.svgs.icMoney
                  : Assets.svgs.icQrPay,
              width: 25,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              payment.toLowerCase() == PaymentMethod.cash.name
                  ? paymentMethodCash.tr
                  : paymentMethodQr.tr,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.start,
              maxLines: 1,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontFamily: FontFamily.manrope,
              ),
            ),
            Visibility(
              visible: serviceType.toLowerCase() != ServiceType.free.name,
              child: Expanded(
                child: Text(
                  data['estimatedCost'] == null
                      ? ""
                      : "BS ${data['estimatedCost']}",
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontFamily: FontFamily.manrope,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getStatusTextMsg(String status) {
    if (status == 'taken') {
      return isOnTheWay.tr;
    } else if (status == 'waiting') {
      return driverArrived.tr;
    } else if (status == 'started') {
      return journeyHasBegun.tr;
    } else if (status == 'ended') {
      return destinationArrived.tr;
    } else {
      return "";
    }
  }

  Widget _buildAddressWidget(Map<String, dynamic> data) {
    String service = data['serviceType'] ?? "free";
    return Visibility(
      visible: service != "free",
      child: Column(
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
                            text: " ${data['pickupAddress']}",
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
                        text: " ${data['dropoffAddress']}",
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
      ),
    );
  }

  Widget _buildCostWidget(Map<String, dynamic> data) {
    String payment = data['paymentMethod'] ?? "cash";
    String status = data['status'] ?? "started";
    double totalCost = data['totalCost'] ?? 0.0;
    return Visibility(
      visible: status == 'ended',
      child: Padding(
        padding: EdgeInsets.only(
          top: 10,
          bottom: 20,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Card(
              elevation: 0,
              color: AppColor.green100.withAlpha(80),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Text(
                  "${totalToPay.tr} BS $totalCost",
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.green200,
                    fontWeight: FontWeight.w900,
                    fontFamily: FontFamily.manrope,
                  ),
                ),
              ),
            ),
            Expanded(child: Container()),
            SvgPicture.asset(
              payment.toLowerCase() == PaymentMethod.cash.name
                  ? Assets.svgs.icMoney
                  : Assets.svgs.icQrPay,
              width: 25,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              payment.toLowerCase() == PaymentMethod.cash.name
                  ? paymentMethodCash.tr
                  : paymentMethodQr.tr,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.start,
              maxLines: 1,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontFamily: FontFamily.manrope,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactWidget(Map<String, dynamic> data) {
    return Padding(
      padding: EdgeInsets.only(),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
              ),
              child: OutlinedButton(
                onPressed: () {
                  chatController.authUserId.value =
                      appController.loggedInUser?.firebaseUid ?? "";
                  chatController.receiverName.value = data['driverName'] ?? "";
                  chatController.receiverFUid.value = data['driverId'] ?? "";
                  chatController.receiverPhoneNumber.value =
                      data['driverPhoneNumber'] ?? "";
                  chatController.receiverPhotoUrl.value =
                      data['driverPhoto'] ?? "";
                  chatController.receiverSubtitle.value =
                      data['vehicleNumber'] ?? "";
                  Get.toNamed(AppRoute.inRideChat);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    writeMessage.tr,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: AppColor.neural800,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 10,
              right: 10,
            ),
            child: Visibility(
              visible: data['status'] == 'taken',
              child: ElevatedButton(
                onPressed: () {
                  showCancelDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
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
          ),
          ElevatedButton(
            onPressed: data['driverPhoneNumber'] == null ||
                    data['driverPhoneNumber'].length < 6
                ? null
                : () {
                    makePhoneCall(data['driverPhoneNumber']);
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
            child: Text(
              call.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }

  void showCancelDialog() {
    var isDialogOpen = Get.isDialogOpen ?? false;
    if (isDialogOpen) return;
    Get.dialog(
      AlertDialog(
        title: Text(cancelTripTitle.tr),
        content: Text(cancelTripMsg.tr),
        actions: [
          // "Yes" button to restart timer
          TextButton(
            onPressed: () async {
              Get.back(); // Close the dialog
              //Cancel request
              var map = homeController.activeRequest.value;
              if (map == null) return;
              int requestId = map["requestId"];
              showLoadingDialog();
              var apiRequestTask = await homeController.cancelTrip(
                  appController.getBearerToken(), requestId);
              dismissDialog();
              if (apiRequestTask.isSuccessful) {
              } else {
                showErrorSnackBar(errorFailed.tr, "Please try again");
              }
            },
            child: Text(yes.tr),
          ),
          // "No" button to dismiss dialog or stop waiting
          TextButton(
            onPressed: () async {
              Get.back(); // Close the dialog
            },
            child: Text(cancel.tr),
          ),
        ],
      ),
      barrierDismissible: false, // Prevent dismissing dialog by tapping outside
    );
  }
}
