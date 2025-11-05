import 'package:avees/app/colors.dart';
import 'package:avees/gen/assets.gen.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/passenger/home/bottomsheet/service_type.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../data/repository/response_models/service_request_model.dart';
import '../../../utils/functions_utils.dart';
import '../../common/trip_history/trip_history_controller.dart';

class DriverTripDetailsScreen extends StatelessWidget {
  final TripHistoryController controller = Get.put(TripHistoryController());

  DriverTripDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (controller.selectedTrip != null &&
          controller.selectedTrip?.dropOffLatitude != null &&
          controller.selectedTrip?.dropOffLongitude != null) {
        await controller.fetchStaticMapRouteImage(
          controller.selectedTrip!.pickupLatitude,
          controller.selectedTrip!.pickupLongitude,
          controller.selectedTrip!.dropOffLatitude!,
          controller.selectedTrip!.dropOffLongitude!,
        );
      }
    });
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.access_time_filled,
                    size: 24,
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: Text(
                      formatDateTime(controller.selectedTrip!.updatedAt),
                      style: TextStyle(
                        color: AppColor.neural1000,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    Assets.svgs.icMoney,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      AppColor.neural1000,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    "BS ${controller.selectedTrip!.totalCost}",
                    style: TextStyle(
                      color: AppColor.neural1000,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 5,
                  bottom: 10,
                ),
                child: Obx(
                  () => Visibility(
                    visible: controller.encodedPolyline.isNotEmpty,
                    child: Card(
                      color: Colors.white,
                      elevation: 0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: CachedNetworkImage(
                          height: 200,
                          fit: BoxFit.fitHeight,
                          imageUrl:
                              "https://avees.app/api/static-map/encoded-polyline?encoded_polyline=${controller.encodedPolyline.value}&service_id=${controller.selectedTrip!.id}",
                          placeholder: (context, url) => Center(
                            child: CircularProgressIndicator(),
                          ),
                          errorWidget: (context, url, error) =>
                              Icon(Icons.error),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              _buildAddressWidget(controller.selectedTrip!),
              SizedBox(
                height: 10,
              ),
              _buildServiceDetailsWidget(controller.selectedTrip!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String icon,
    required String title,
    VoidCallback? onPressed,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FloatingActionButton(
          onPressed: onPressed,
          elevation: 0,
          heroTag: title,
          backgroundColor: AppColor.neural200,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          child: Padding(
            padding: EdgeInsets.all(10),
            child: SvgPicture.asset(
              icon,
              height: 24,
            ),
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: AppColor.neural1000,
          ),
        ),
      ],
    );
  }

  Widget _buildAddressWidget(ServiceRequest data) {
    return Container(
      padding: EdgeInsets.only(
        left: 10,
        right: 10,
        top: 10,
        bottom: 20,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColor.neural300,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            addressDetails.tr,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: AppColor.neural1000,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          SizedBox(
            height: 10,
          ),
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
                    child: Text(
                      data.pickupAddress,
                      style: TextStyle(
                        color: AppColor.neural800,
                        fontWeight: FontWeight.normal,
                        fontSize: 15,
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
                child: Text(
                  data.dropOffAddress ?? "Not found",
                  style: TextStyle(
                    color: AppColor.neural800,
                    fontWeight: FontWeight.normal,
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

  Widget _buildServiceDetailsWidget(ServiceRequest data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          serviceDetails.tr,
          style: TextStyle(
            fontSize: 20,
            color: AppColor.neural1000,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              passenger.tr,
              style: TextStyle(
                fontSize: 16,
                color: AppColor.neural1000,
              ),
            ),
            Expanded(
              child: Text(
                data.customerName ?? "",
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColor.neural1000,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              typeOfService.tr,
              style: TextStyle(
                fontSize: 16,
                color: AppColor.neural1000,
              ),
            ),
            Expanded(
              child: Text(
                data.requestType == "free" ? free.tr : straight.tr,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColor.neural1000,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              typeOfVehicle.tr,
              style: TextStyle(
                fontSize: 16,
                color: AppColor.neural1000,
              ),
            ),
            Expanded(
              child: Text(
                data.serviceType == "moto" ? motoTrip.tr : autoTrip.tr,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColor.neural1000,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              paymentMethod.tr,
              style: TextStyle(
                fontSize: 16,
                color: AppColor.neural1000,
              ),
            ),
            Expanded(
              child: Text(
                data.paymentMethod == "cash"
                    ? paymentMethodCash.tr
                    : paymentMethodQr.tr,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColor.neural1000,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 15,
            bottom: 15,
          ),
          child: Container(
            color: AppColor.neural200,
            height: 2,
          ),
        ),
        Text(
          amountsToBePaid.tr,
          style: TextStyle(
            fontSize: 20,
            color: AppColor.neural1000,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Visibility(
          visible: data.requestType != ServiceType.free.name,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: 10,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  baseRate.tr,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColor.neural1000,
                  ),
                ),
                Expanded(
                  child: Text(
                    "BS ${data.totalCost}",
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColor.neural1000,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              totalPaid.tr,
              style: TextStyle(
                fontSize: 16,
                color: AppColor.neural1000,
              ),
            ),
            Expanded(
              child: Text(
                "BS ${data.totalCost}",
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColor.neural1000,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
