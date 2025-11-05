import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/app/colors.dart';
import 'package:avees/gen/fonts.gen.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/common/mode_switch/mode_switch_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ModeSwitchScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final ModeSwitchScreenController controller =
      Get.put(ModeSwitchScreenController());
  final WidgetStateProperty<Color?> trackColor =
      WidgetStateProperty<Color?>.fromMap(
    <WidgetStatesConstraint, Color>{
      WidgetState.selected: AppColor.primary,
    },
  );

  // This object sets the track color based on two WidgetState attributes.
  // If neither state applies, it resolves to null.
  final WidgetStateProperty<Color?> overlayColor =
      WidgetStateProperty<Color?>.fromMap(
    <WidgetState, Color>{
      WidgetState.selected: Colors.amber.withValues(alpha: 0.54),
      WidgetState.disabled: Colors.grey.shade400,
    },
  );

  ModeSwitchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Container(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                modeSwitch.tr,
                style: TextStyle(
                  fontFamily: FontFamily.manrope,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Obx(
              () => Switch(
                overlayColor: overlayColor,
                trackColor: trackColor,
                thumbColor: const WidgetStatePropertyAll<Color>(Colors.black),
                value: appController.loggedInUser?.activeAsDriver ?? false,
                onChanged: (value) async {
                  await controller.changeUserMode(
                      appController.getBearerToken(), value ? 1 : 0);
                  if (controller.isSuccess.value) {
                    if (controller.isDriver.value) {
                      Get.offAllNamed(AppRoute.driverHome);
                    } else {
                      Get.offAllNamed(AppRoute.home);
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
