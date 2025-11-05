import 'package:avees/ui/passenger/home/bottomsheet/active_ride_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/logger.dart';
import 'bottom_sheet_container_controller.dart';
import 'searching_driver_widget.dart';
import 'service_request_configuration_widget.dart';
import 'sheet_child_view_type.dart';
import 'straight_service_cost_overview_widget.dart';

class BottomSheetContainer extends StatelessWidget {
  final BottomSheetContainerController sheetContainerController = Get.find();
  final GlobalKey _bottomSheetKey = GlobalKey();

  BottomSheetContainer({super.key});

  @override
  Widget build(BuildContext context) {
    var deviceHeight = MediaQuery.sizeOf(context).height;
    return Obx(
      () => ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: deviceHeight * sheetContainerController.sheetHeightFactor,
        ),
        child: Card(
          key: _bottomSheetKey,
          color: Colors.white,
          margin: EdgeInsets.zero,
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.0), // Top left corner
              topRight: Radius.circular(20.0), // Top right corner
              bottomLeft: Radius.zero, // Bottom left corner
              bottomRight: Radius.zero, // Bottom right corner
            ), // Rounded corners
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 15,
              right: 15,
            ),
            child: getChild(sheetContainerController.sheetChildView.value),
          ),
        ),
      ),
    );
  }

  Widget getChild(SheetChildViewType sheetChildView) {
    Log().d("getChild >> viewType $sheetChildView");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final RenderObject? renderObject =
          _bottomSheetKey.currentContext?.findRenderObject();

      if (renderObject != null) {
        var renderBox = renderObject as RenderBox;
        sheetContainerController.bottomSheetHeight.value =
            renderBox.size.height;
      }
    });
    switch (sheetChildView) {
      case SheetChildViewType.requestView:
        return ServiceRequestConfigWidget();
      case SheetChildViewType.freeServiceSearch:
        return FreeServiceSearchWidget();
      case SheetChildViewType.straightServiceCostPreview:
        return StraightServiceCostOverviewWidget();
      case SheetChildViewType.straightServiceSearch:
        return StraightServiceSearchWidget();
      case SheetChildViewType.activeRideView:
        return ActiveRideWidget();
    }
  }
}
