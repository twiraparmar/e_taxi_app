import 'package:avees/app/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/colors.dart';
import '../../../data/repository/response_models/service_request_model.dart';
import '../../../strings/string_keys.dart';
import '../../../utils/functions_utils.dart';
import '../../common/trip_history/trip_history_controller.dart';

class DriverTripHistoryScreen extends StatelessWidget {
  final TripHistoryController controller = Get.put(TripHistoryController());

  DriverTripHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          bottom: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              myTravels.tr,
              style: TextStyle(
                fontSize: 20,
                color: AppColor.neural1000,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value && controller.currentPage == 1) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: AppColor.primary,
                    ),
                  );
                } else {
                  return ListView.separated(
                    controller: controller.scrollController,
                    itemCount: controller.tripHistory.length,
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: 10,
                      );
                    },
                    itemBuilder: (context, index) {
                      var data = controller.tripHistory[index];
                      return _buildHistoryListItem(data);
                    },
                  );
                }
              }),
            ),
            Obx(
              () => Visibility(
                visible:
                    controller.isLoading.value && controller.currentPage > 1,
                child: SizedBox(
                  height: 50,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColor.primary,
                    ),
                  ),
                ),
              ),
            ),
          ],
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
    );
  }

  Widget _buildHistoryListItem(ServiceRequest data) {
    return GestureDetector(
      onTap: () {
        controller.selectedTrip = data;
        controller.encodedPolyline.value = "";
        Get.toNamed(AppRoute.driverTripDetails);
      },
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColor.neural300,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    formatDateTime(data.updatedAt),
                    style: TextStyle(
                      color: AppColor.neural1000,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                Text(
                  "BS ${data.totalCost}",
                  style: TextStyle(
                    color: AppColor.neural1000,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            _buildAddressWidget(data),
          ],
        ),
      ),
    );
  }
}
