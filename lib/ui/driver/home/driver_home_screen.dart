import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/gen/assets.gen.dart';
import 'package:avees/gen/fonts.gen.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/common/chat/in_ride_chat_controller.dart';
import 'package:avees/ui/driver/home/driver_home_controller.dart';
import 'package:avees/ui/driver/home/driver_home_screen_ui_state.dart';
import 'package:avees/ui/passenger/home/bottomsheet/service_type.dart';
import 'package:avees/ui/passenger/payment_method/payment_method.dart';
import 'package:avees/utils/app_ui_utils.dart';
import 'package:avees/utils/dialog_utils.dart';
import 'package:avees/utils/logger.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:slider_button/slider_button.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/colors.dart';
import '../../../utils/functions_utils.dart';
import '../../passenger/home/bottomsheet/vehicle_type.dart';

class DriverHomeScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final DriverHomeController homeController = Get.put(DriverHomeController());
  final InRideChatController chatController = Get.put(InRideChatController());
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final Duration exitDuration = Duration(seconds: 2);

  DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((time) async {
      if (!appController.hasValidSession()) {
        appController.initializeSession();
      }
      if (appController.isServiceStarted.value) {
        homeController.startService(appController);
      }
      var isEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isEnabled) {
        showInfoSnackBar(
          locationServiceDisabledTitle.tr,
          locationServiceDisabledMsg.tr,
        );
      }
      appController.requestNotificationPermission();
      homeController.checkForDriverLastOngoingServiceRequest();
    });
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (homeController.popCounter == 1) {
          SystemNavigator.pop();
          return;
        }
        homeController.popCounter++;
        Future.delayed(exitDuration).then((_) {
          homeController.popCounter = 0;
        });
        Get.showSnackbar(
          GetSnackBar(
            message: 'Pulse nuevamente para cerrar sesión',
            duration: exitDuration,
            isDismissible: false,
            snackPosition: SnackPosition.BOTTOM,
          ),
        );
        Log().d(
            "HomeScreen didPop: $didPop counter ${homeController.popCounter}");
      },
      child: Scaffold(
        key: _scaffoldKey,
        extendBody: false,
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned.fill(
              child: Obx(
                () {
                  Set<Marker> markers = {};
                  markers.addAll(appController.currentPositionMarker.value);
                  markers.addAll(homeController.mapMarkers.value);
                  return GoogleMap(
                    mapType: MapType.normal,
                    initialCameraPosition: getInitialCameraPosition(),
                    zoomControlsEnabled: false,
                    myLocationButtonEnabled: false,
                    compassEnabled: false,
                    polylines: homeController.polyLine,
                    markers: markers,
                    onMapCreated: (GoogleMapController controller) {
                      homeController.mapController = controller;
                      homeController.moveToMyLocation();
                      appController.startListeningLocationUpdate();
                    },
                  );
                },
              ),
            ),
            Positioned(
              top: 5,
              left: 15,
              right: 15,
              child: SafeArea(
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FloatingActionButton(
                        onPressed: () {
                          _scaffoldKey.currentState?.openDrawer();
                        },
                        mini: true,
                        backgroundColor: Colors.white,
                        heroTag: "floating_menu_button",
                        child: const Icon(
                          Icons.menu_sharp,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Card(
                        color: AppColor.neural800,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 5,
                            bottom: 5,
                            left: 10,
                            right: 10,
                          ),
                          child: Column(
                            children: [
                              Text(
                                balance.tr,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontFamily: FontFamily.manrope,
                                ),
                              ),
                              Obx(
                                () => Text(
                                  "BS ${homeController.currentBalance.value.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: FontFamily.manrope,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Obx(
                      () => Visibility(
                        visible: homeController.activeRequest.value != null &&
                            homeController
                                    .activeRequest.value!['serviceType'] !=
                                ServiceType.free.name,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: FloatingActionButton(
                            onPressed: () {
                              var serviceData =
                                  homeController.activeRequest.value;
                              var pickLat = serviceData!['pickupLatitude'];
                              var pickLng = serviceData['pickupLongitude'];
                              var dropLat = serviceData['dropoffLatitude'];
                              var dropLng = serviceData['dropoffLongitude'];
                              _launchNavigation(
                                  pickLat, pickLng, dropLat, dropLng);
                            },
                            mini: true,
                            backgroundColor: Colors.white,
                            heroTag: "floating_nav_button",
                            child: Transform.rotate(
                              angle: 45,
                              child: const Icon(
                                Icons.navigation,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 2 * kToolbarHeight,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 15,
                  right: 15,
                  bottom: 15,
                ),
                child: Obx(
                  () {
                    Map<String, dynamic> data =
                        homeController.activeRequest.value ?? {};
                    return Visibility(
                      visible: homeController.activeRequest.value != null,
                      child: Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                top: 20,
                                left: 10,
                                right: 10,
                              ),
                              child: Text(
                                ServiceType.free.name == data['serviceType']
                                    ? freeService.tr
                                    : "BS ${data['estimatedCost']}",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            _buildAddressWidget(data),
                            Visibility(
                              visible: data['status'] == 'taken',
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: 25,
                                  right: 25,
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            travelCode.tr,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: AppColor.neural1000,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          "${data['code']}",
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: AppColor.primary,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Obx(() {
                                      if (appController.currentPositionMarker
                                              .value.isNotEmpty &&
                                          !homeController
                                              .isMaxWaitingReached.value) {
                                        homeController.checkForActiveRequest(
                                            appController.currentPositionMarker
                                                .value.first.position);
                                      } else if (homeController
                                          .isMaxWaitingReached.value) {
                                        showWaitingEndedDialog();
                                      }
                                      return Visibility(
                                        visible: homeController
                                                .remainingWaitingTime.value >
                                            0,
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                waitingTime.tr,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  color: AppColor.neural1000,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text(
                                              homeController.formatTime(
                                                  homeController
                                                      .remainingWaitingTime
                                                      .value),
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color: AppColor.primary,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ),
                            Visibility(
                              visible: false,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: 10,
                                  left: 25,
                                  right: 25,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        waitingTime.tr,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: AppColor.neural1000,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      "4:58",
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: AppColor.neural800,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 15,
                  right: 15,
                  bottom: 15,
                ),
                child: Obx(
                  () {
                    Map<String, dynamic> data =
                        homeController.incomingRequest.value ?? {};
                    return Visibility(
                      visible: homeController.incomingRequest.value != null,
                      child: Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                                bottomRight: Radius.circular(0),
                                bottomLeft: Radius.circular(0),
                              ),
                              child: LinearProgressIndicator(
                                value: .5,
                                color: AppColor.primary,
                                backgroundColor: AppColor.neural200,
                                minHeight: 8,
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(5),
                                  bottomRight: Radius.circular(5),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                left: 10,
                                right: 10,
                                top: 10,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      ServiceType.free.name ==
                                              data['serviceType']
                                          ? freeService.tr
                                          : "BS ${data['estimatedCost']}",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Visibility(
                                    visible: data['serviceType'] !=
                                        ServiceType.delivery.name,
                                    child: SvgPicture.asset(
                                      Assets.svgs.icUserGroup,
                                      width: 20,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    data['serviceType'] != ServiceType.delivery.name
                                        ? "${data['passengerCount'] ?? 1}"
                                        : deliveryService.tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.start,
                                    maxLines: 1,
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: data['serviceType'] !=
                                              ServiceType.delivery.name
                                          ? Colors.black
                                          : AppColor.primary,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: FontFamily.manrope,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _buildAddressWidget(data),
                            _buildTripTypeWidget(),
                            _buildRequestActionButtonWidget(),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        floatingActionButton:
            Obx(() => _buildFloatingButtons(homeController.uiState.fabType)),
        drawer: Drawer(
          backgroundColor: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 200,
                margin: EdgeInsets.only(
                  bottom: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                ),
                child: Obx(
                  () => Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CachedNetworkImage(
                        height: 70,
                        width: 70,
                        imageUrl: "${appController.loggedInUser?.profilePhoto}",
                        imageBuilder: (context, imageProvider) => Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(70),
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
                      Text(
                        "${appController.loggedInUser?.firstName ?? ""} ${appController.loggedInUser?.lastName ?? ""}",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: FontFamily.manrope,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        appController.loggedInUser?.email ?? "",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: FontFamily.manrope,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Obx(
                        () => Text(
                          "${homeController.myRating.value?.ratingAsDriver ?? 0} \u2B50",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: FontFamily.manrope,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    drawerMenuItemWidget(
                      title: myAccount.tr,
                      iconPath: Assets.svgs.icUser,
                      type: DrawerMenuItemType.start,
                      onTap: () async {
                        await navigateToRoute(AppRoute.passengerProfile);
                      },
                    ),
                    drawerMenuItemWidget(
                      title: wallet.tr,
                      iconPath: Assets.svgs.icWallet,
                      type: DrawerMenuItemType.start,
                      onTap: () async {
                        await navigateToRoute(AppRoute.driverWallet);
                      },
                    ),
                    drawerMenuItemWidget(
                      title: myTravels.tr,
                      iconPath: Assets.svgs.icLine,
                      onTap: () async {
                        await navigateToRoute(AppRoute.driverTripHistory);
                      },
                    ),
                    drawerMenuItemWidget(
                      title: paymentMethod.tr,
                      iconPath: Assets.svgs.icInfo,
                      onTap: () async {
                        await navigateToRoute(AppRoute.paymentMethod);
                      },
                    ),
                    drawerMenuItemWidget(
                      title: aid.tr,
                      iconPath: Assets.svgs.icWallet,
                      onTap: () async {
                        await navigateToRoute(AppRoute.aid);
                      },
                    ),
                    drawerMenuItemWidget(
                      title: configuration.tr,
                      iconPath: Assets.svgs.icSettings,
                      onTap: () async {
                        await navigateToRoute(AppRoute.configuration);
                      },
                    ),
                    drawerMenuItemWidget(
                      title: support.tr,
                      iconPath: Assets.svgs.icSupport,
                      onTap: () async {},
                    ),
                    drawerMenuItemWidget(
                      title: logOut.tr,
                      iconPath: Assets.svgs.icSignout,
                      type: DrawerMenuItemType.end,
                      onTap: () async {
                        _scaffoldKey.currentState?.closeDrawer();
                        showLoadingDialog(title: logOut.tr);
                        await appController.signOut();
                        await appController.stopListeningLocationUpdate();
                        dismissDialog();
                        Get.offAllNamed(AppRoute.authOnBoard);
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                  left: 10,
                  right: 10,
                ),
                child: ElevatedButton(
                  onPressed: () {
                    if (appController.loggedInUser != null &&
                        appController.loggedInUser!.isDriver) {
                      Get.toNamed(AppRoute.switchUserMode);
                    } else {
                      Get.toNamed(AppRoute.driverVehicleSelection);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                  child: Text(
                    passengerMode.tr,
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

  Future<void> navigateToRoute(String route) async {
    _scaffoldKey.currentState?.closeDrawer();
    await Future.delayed(Duration(milliseconds: 200));
    Get.toNamed(route);
  }

  CameraPosition getInitialCameraPosition() {
    LatLng coordinate;
    if (appController.currentPosition.value != null) {
      coordinate = LatLng(appController.currentPosition.value!.latitude,
          appController.currentPosition.value!.longitude);
    } else {
      coordinate = LatLng(-16.489689, -68.119293); //La Paz Bolivia capital
    }
    return CameraPosition(
      target: coordinate,
      zoom: 18,
    );
  }

  Widget _buildFloatingButtons(DriverHomeFabType fabType) {
    switch (fabType) {
      case DriverHomeFabType.none:
        return Container();
      case DriverHomeFabType.idle:
        return _idleFloatingButtons();
      case DriverHomeFabType.ride:
        return _ridingFloatingButtons();
    }
  }

  Widget _idleFloatingButtons() {
    var isServiceStarted = appController.isServiceStarted.value;
    return Padding(
      padding: EdgeInsets.only(left: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              homeController.moveToMyLocation();
            },
            backgroundColor: Colors.white,
            mini: true,
            heroTag: "floating_my_location_button",
            child: const Icon(
              Icons.my_location,
              color: Colors.black,
            ),
          ),
          SizedBox(
            height: 5,
          ),
          SliderButton(
              action: () async {
                if (isServiceStarted) {
                  homeController.stopService(appController);
                } else {
                  homeController.startService(appController);
                }
                appController.isServiceStarted.value = !isServiceStarted;
                return false;
              },
              radius: 10,
              height: 60,
              width: double.infinity,
              buttonSize: 50,
              baseColor: Colors.white,
              highlightedColor: Colors.black,
              backgroundColor:
                  isServiceStarted ? AppColor.red200 : AppColor.green200,
              alignLabel: Alignment.center,
              label: Text(
                isServiceStarted ? stopService.tr : startService.tr,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              icon: Center(
                child: Icon(
                  Icons.arrow_forward,
                  color: isServiceStarted ? AppColor.red200 : AppColor.green200,
                ),
              ),
              boxShadow: BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 4,
              )),
        ],
      ),
    );
  }

  Widget _ridingFloatingButtons() {
    Map<String, dynamic> data = homeController.activeRequest.value ?? {};
    String? customerPhone = data['customerPhoneNumber'];
    return Padding(
      padding: EdgeInsets.only(left: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Visibility(
                visible: customerPhone != null && customerPhone.length >= 6,
                child: FloatingActionButton(
                  onPressed: () async {
                    await makePhoneCall(customerPhone!);
                  },
                  backgroundColor: Colors.white,
                  mini: true,
                  heroTag: "floating_ride_call",
                  child: SvgPicture.asset(Assets.svgs.icCallBlue),
                ),
              ),
              Obx(
                () => Badge(
                  backgroundColor:
                      hasUnSeenMessage.value ? Colors.red : Colors.transparent,
                  label: null,
                  smallSize: 15,
                  child: FloatingActionButton(
                    onPressed: () {
                      chatController.authUserId.value =
                          appController.loggedInUser?.firebaseUid ?? "";
                      chatController.receiverName.value =
                          data['customerName'] ?? "";
                      chatController.receiverFUid.value =
                          data['customerId'] ?? "";
                      chatController.receiverPhoneNumber.value =
                          data['customerPhoneNumber'] ?? "";
                      chatController.receiverPhotoUrl.value =
                          data['customerPhoto'] ?? "";
                      chatController.receiverSubtitle.value =
                          "${data['customerRating'] ?? ""} \u2B50";
                      Get.toNamed(AppRoute.inRideChat);
                    },
                    backgroundColor: Colors.white,
                    mini: true,
                    heroTag: "floating_ride_chat",
                    child: SvgPicture.asset(Assets.svgs.icChatBlue),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          SliderButton(
              action: () async {
                var status = data['status'];
                var requestId = data['requestId'];
                showLoadingDialog();
                if (status == 'taken') {
                  await homeController.startTravel(appController, requestId);
                  dismissDialog();
                } else if (status == 'started') {
                  var serviceRequest =
                      await homeController.endTravel(appController, requestId);
                  dismissDialog();
                  if (serviceRequest != null) {
                    Get.toNamed(AppRoute.serviceSummary,
                        arguments: serviceRequest);
                    homeController.stopListeningActiveRequest();
                  } else {
                    showErrorSnackBar(errorFailed.tr, "Could not end the trip");
                  }
                } else {
                  dismissDialog();
                }

                return false;
              },
              radius: 10,
              height: 60,
              width: double.infinity,
              buttonSize: 50,
              baseColor: Colors.white,
              highlightedColor: Colors.black,
              backgroundColor: AppColor.secondary200,
              alignLabel: Alignment.center,
              label: Text(
                data['status'] == 'started'
                    ? swipeStopService.tr
                    : swipeStartService.tr,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              icon: Center(
                child: Icon(
                  Icons.arrow_forward,
                  color: AppColor.secondary200,
                ),
              ),
              boxShadow: BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 4,
              )),
        ],
      ),
    );
  }

  Widget _buildAddressWidget(Map<String, dynamic> data) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
      ),
      child: Column(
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
                  originDistance.trArgs([homeController.originDistance]),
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
                    child: Text(
                      "${data['pickupAddress']}",
                      style: TextStyle(
                        color: AppColor.neural700,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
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
                  data['dropoffAddress'] == null
                      ? destinationFree.tr
                      : destinationDistance
                          .trArgs([homeController.destinationDistance]),
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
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
                child: Text(
                  "${data['dropoffAddress'] ?? ""}",
                  style: TextStyle(
                    color: AppColor.neural700,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTripTypeWidget() {
    Map<String, dynamic> data = homeController.incomingRequest.value ?? {};
    String vehicleType = data['vehicleType'] ?? "moto";
    String payment = data['paymentMethod'] ?? "cash";
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: 20,
      ),
      child: Row(
        children: [
          Image.asset(
            vehicleType.toLowerCase() == VehicleType.moto.name
                ? Assets.images.icMoto.path
                : Assets.images.icAuto.path,
            width: 25,
          ),
          SizedBox(
            width: 5,
          ),
          Expanded(
            child: Text(
              vehicleType.toLowerCase() == VehicleType.moto.name
                  ? motoTrip.tr
                  : autoTrip.tr,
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
    );
  }

  Widget _buildRequestActionButtonWidget() {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: 20,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          ElevatedButton(
            onPressed: () async {
              if (homeController.incomingRequest.value != null) {
                int requestId =
                    homeController.incomingRequest.value!['requestId'];
                showLoadingDialog();
                await homeController.rejectRequest(appController, requestId);
                dismissDialog();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
            child: Icon(
              Icons.close,
              size: 24,
              color: Colors.black,
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: ElevatedButton(
              onPressed: () async {
                if (homeController.incomingRequest.value != null) {
                  int requestId =
                      homeController.incomingRequest.value!['requestId'];
                  showLoadingDialog();
                  var isTaken = await homeController.acceptRequest(
                      appController, requestId);
                  dismissDialog();
                  if (isTaken) {
                    //TODO goto live ride page
                  } else {
                    showErrorSnackBar(
                        errorFailed.tr, serviceRequestNotAvailable.tr);
                    await homeController.rejectRequest(
                        appController, requestId);
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
              child: Text(
                accept.tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showWaitingEndedDialog() {
    var isDialogOpen = Get.isDialogOpen ?? false;
    if (isDialogOpen) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.dialog(
        AlertDialog(
          title: Text(waitingEndedTitle.tr),
          content: Text(waitingEndedBody.tr),
          actions: [
            // "Yes" button to restart timer
            TextButton(
              onPressed: () {
                Get.back(); // Close the dialog
                homeController.startWaitingTimer(); // Restart the timer
              },
              child: Text(yes.tr),
            ),
            // "No" button to dismiss dialog or stop waiting
            TextButton(
              onPressed: () async {
                Get.back(); // Close the dialog
                //Cancel request
                var map = homeController.activeRequest.value;
                if (map == null) return;
                int requestId = map["requestId"];
                showLoadingDialog();
                var apiRequestTask = await homeController.cancelTripOnTimeOut(
                    appController.getBearerToken(), requestId);
                dismissDialog();
                homeController.isMaxWaitingReached.value = false;
                if (apiRequestTask.isSuccessful) {
                  homeController.fetchCurrentBalance();
                  Get.offAllNamed(AppRoute.driverHome);
                } else {
                  showErrorSnackBar(errorFailed.tr, "Please try again");
                }
              },
              child: Text(cancel.tr),
            ),
          ],
        ),
        barrierDismissible:
            false, // Prevent dismissing dialog by tapping outside
      );
    });
  }

  void _launchNavigation(
      double startLat, double startLng, double endLat, double endLng) async {
    String googleMapsUrl =
        "https://www.google.com/maps/dir/?api=1&origin=$startLat,$startLng&destination=$endLat,$endLng&travelmode=driving";
    String wazeUrl = "https://waze.com/ul?ll=$endLat,$endLng&navigate=yes";

    if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
      await launchUrl(Uri.parse(googleMapsUrl),
          mode: LaunchMode.externalApplication);
    } else if (await canLaunchUrl(Uri.parse(wazeUrl))) {
      await launchUrl(Uri.parse(wazeUrl), mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        "Error",
        "No navigation apps found",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
