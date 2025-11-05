import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/near_by_driver_model.dart';
import 'package:avees/gen/assets.gen.dart';
import 'package:avees/gen/fonts.gen.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/passenger/home/bottomsheet/bottom_sheet_container.dart';
import 'package:avees/utils/app_ui_utils.dart';
import 'package:avees/utils/dialog_utils.dart';
import 'package:avees/utils/logger.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../app/colors.dart';
import '../../../data/firebase/cloud_firestore_database.dart';
import '../../../data/firebase/models/cloud_service_request_model.dart';
import '../../common/chat/in_ride_chat_controller.dart';
import 'bottomsheet/bottom_sheet_container_controller.dart';
import 'bottomsheet/sheet_child_view_type.dart';
import 'bottomsheet/vehicle_type.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final HomeController homeController = Get.put(HomeController());
  final BottomSheetContainerController bottomSheetContainerController =
      Get.put(BottomSheetContainerController());
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final exitDuration = Duration(seconds: 2);

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((time) async {
      if (!appController.hasValidSession()) {
        appController.initializeSession();
      }
      var isEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isEnabled) {
        showInfoSnackBar(
          locationServiceDisabledTitle.tr,
          locationServiceDisabledMsg.tr,
        );
      }
      appController.requestNotificationPermission();
      homeController.checkForUserLastOngoingServiceRequest();
    });
    var paddingTop = MediaQuery.of(context).padding.top;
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
                () => AbsorbPointer(
                  absorbing: homeController.nearByDrivers.isNotEmpty,
                  child: GoogleMap(
                    mapType: MapType.normal,
                    initialCameraPosition: getInitialCameraPosition(),
                    zoomControlsEnabled: false,
                    myLocationEnabled: true,
                    myLocationButtonEnabled: false,
                    compassEnabled: false,
                    markers: homeController.activeRequest.value != null
                        ? homeController.mapMarkers.value
                        : appController.mapMarkers.value,
                    polylines: homeController.activeRequest.value != null
                        ? homeController.polyLine
                        : {},
                    onMapCreated: (GoogleMapController controller) {
                      homeController.mapController = controller;
                      homeController.moveToMyLocation();
                      appController.startListeningLocationUpdate();
                    },
                  ),
                ),
              ),
            ),
            Positioned(
              top: 5,
              left: 15,
              right: 15,
              child: SafeArea(
                child: Stack(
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
                  ],
                ),
              ),
            ),
            Obx(
              () {
                return Positioned(
                  top: paddingTop + kToolbarHeight,
                  bottom:
                      bottomSheetContainerController.bottomSheetHeight.value +
                          20,
                  left: 0,
                  right: 0,
                  child: homeController.nearByDrivers.isEmpty
                      ? Container()
                      : ListView.separated(
                          padding: const EdgeInsets.only(
                            left: 20,
                            right: 20,
                          ),
                          itemBuilder: (BuildContext context, int index) {
                            var nearByDriver =
                                homeController.nearByDrivers[index];
                            return _buildNearByDriverWidget(nearByDriver);
                          },
                          itemCount: homeController.nearByDrivers.length,
                          separatorBuilder: (BuildContext context, int index) {
                            return Container(
                              color: Colors.transparent,
                              height: 10,
                            );
                          },
                        ),
                );
              },
            ),
          ],
        ),
        floatingActionButton: Obx(
          () => Visibility(
            visible: !bottomSheetContainerController.isSearchingForDriver,
            child: FloatingActionButton(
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
          ),
        ),
        bottomSheet: Obx(
          () {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Map<String, dynamic>? data = homeController.activeRequest.value;
              if (data != null &&
                  data['status'] == 'completed' &&
                  !(Get.isBottomSheetOpen ?? false)) {
                Get.bottomSheet(_buildReviewBottomSheet(data),
                    isDismissible: false);
                appController.resumeNearByDriverFetching();
              }
            });
            return Visibility(
              visible: homeController.isBottomSheetVisible.value,
              child: Padding(
                padding: EdgeInsets.only(
                  top: 25,
                ),
                child: BottomSheetContainer(),
              ),
            );
          },
        ),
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
                          "${homeController.myRating.value?.ratingAsUser ?? 0} \u2B50",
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
                      title: myTravels.tr,
                      iconPath: Assets.svgs.icLine,
                      onTap: () async {
                        await navigateToRoute(AppRoute.tripHistory);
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
                      )),
                  child: Text(
                    driverMode.tr,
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

  Widget _buildNearByDriverWidget(NearByDriver nearByDriver) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  nearByDriver.vehicleType.toLowerCase() ==
                          VehicleType.moto.name
                      ? Assets.images.icMoto.path
                      : Assets.images.icAuto.path,
                  width: 20,
                ),
                SizedBox(
                  width: 5,
                ),
                Flexible(
                  child: Text(
                    nearByDriver.vehicleType.toLowerCase() ==
                            VehicleType.moto.name
                        ? motoTrip.tr
                        : autoTrip.tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontFamily: FontFamily.manrope,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Profile and details block
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      CachedNetworkImage(
                        height: 70,
                        width: 70,
                        imageUrl: "${nearByDriver.profilePhoto}",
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
                      const SizedBox(width: 5),
                      // User details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${nearByDriver.firstName} ${nearByDriver.lastName}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                                fontFamily: FontFamily.manrope,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${nearByDriver.vehicleBrand}\n${nearByDriver.vehicleNumber}",
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                                fontFamily: FontFamily.manrope,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  "${nearByDriver.rating}",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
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
                      ),
                    ],
                  ),
                ),
                // Time to pickup
                FutureBuilder(
                    future: appController
                        .calculateDriverTime(nearByDriver.firebaseUid),
                    initialData: "",
                    builder: (context, snapshot) {
                      return Text(
                        snapshot.data ?? "",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                          fontFamily: FontFamily.manrope,
                        ),
                      );
                    }),
              ],
            ),
            Obx(
              () => Visibility(
                visible:
                    bottomSheetContainerController.estimatedTripCost.value !=
                        0.0,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 16,
                  ),
                  child: Text(
                    "BS ${bottomSheetContainerController.estimatedTripCost.value}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Colors.black87,
                      fontFamily: FontFamily.manrope,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Buttons for action
            Row(
              children: [
                // Reject button
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      homeController.nearByDrivers.remove(nearByDriver);
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: AppColor.primary,
                      backgroundColor: AppColor.neural300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      decline.tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: FontFamily.manrope,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Accept button
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      homeController.nearByDrivers.remove(nearByDriver);
                      await _sendRequestDriver(nearByDriver);
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: AppColor.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      accept.tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: FontFamily.manrope,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewBottomSheet(Map<String, dynamic> data) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          homeController.clearTripResources();
          bottomSheetContainerController.sheetChildView.value =
              SheetChildViewType.requestView;
        }
      },
      child: Card(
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
                          "${data['driverName']}  ",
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
                  howWasTheTrip.tr,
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
                    homeController.rating = value;
                  },
                  initialRating: 0,
                  maxRating: 5,
                  size: 48,
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 10,
                    right: 10,
                    bottom: 10,
                  ),
                  child: Text(
                    tripFeedbackTitle.tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      fontFamily: FontFamily.manrope,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 10,
                    right: 10,
                    bottom: 10,
                  ),
                  child: TextField(
                    maxLines: 3,
                    maxLength: 200,
                    controller: homeController.commentTextEditingController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: tripFeedbackHint.tr,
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
                      await homeController.sendUserFeedback(
                          appController.getBearerToken(), data['requestId']);
                      Get.back();
                      bottomSheetContainerController.sheetChildView.value =
                          SheetChildViewType.requestView;
                      homeController.clearTripResources();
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
      ),
    );
  }

  Future<void> _sendRequestDriver(NearByDriver nearByDriver) async {
    var data = homeController.onSearchServiceRequest;
    if (data == null) {
      showErrorSnackBar(errorFailed.tr, "Please try again after some time");
      return;
    }
    showLoadingDialog();
    var time = DateTime.parse(data.createdAt).millisecondsSinceEpoch;
    var cloudServiceRequest = CloudServiceRequest(
      requestId: data.id,
      code: data.code,
      pickupLatitude: data.pickupLatitude,
      pickupLongitude: data.pickupLongitude,
      pickupAddress: data.pickupAddress,
      dropoffLatitude: data.dropOffLatitude,
      dropoffLongitude: data.dropOffLongitude,
      dropoffAddress: data.dropOffAddress,
      serviceType: data.requestType,
      vehicleType: data.serviceType,
      paymentMethod: data.paymentMethod,
      estimatedCost: data.totalCost,
      passengerCount: data.passengerCount,
      createdAt: time,
    );
    var token = appController.getBearerToken();
    var task =
        await AppRepository.instance.checkDriverAvailability(token, nearByDriver.id);
    if (task.isSuccessful && task.response != null) {
      var response = task.response!.data;
      if (response != null && response.isAvailable) {
        await CloudFireStoreDatabase.instance
            .saveServiceRequest(nearByDriver.firebaseUid, cloudServiceRequest);
        activeRequestID = data.id;
        dismissDialog();
      } else {
        dismissDialog();
        showErrorSnackBar(errorFailed.tr, "Driver is not available");
        return;
      }
    } else {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, "Driver is not available");
      return;
    }
  }
}
