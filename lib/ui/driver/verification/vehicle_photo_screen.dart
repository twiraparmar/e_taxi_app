import 'package:avees/app/app_controller.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/driver/verification/driver_verification_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';
import '../../../utils/dialog_utils.dart';
import '../../../utils/logger.dart';
import '../../../utils/snackbar_utils.dart';

class VehiclePhotoScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final DriverVerificationController controller = Get.find();

  VehiclePhotoScreen({super.key});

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              vehiclePhoto.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            buildVehiclePhotoWidget(),
            Expanded( child: Container()),
            Padding(
              padding: EdgeInsets.only(
                top: 20,
                bottom: 20,
              ),
              child: ElevatedButton(
                onPressed: _confirmVehiclePhoto,
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )),
                child: Text(
                  accept.tr,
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
    );
  }

  Widget buildVehiclePhotoWidget() {
    return Container(
      decoration: BoxDecoration(
        border: Border.fromBorderSide(
          BorderSide(
            color: AppColor.neural300,
            width: 2.0,
          ),
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 10,
              top: 20,
            ),
            child: Text(
              vehiclePhotoHint.tr,
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
            child: Center(
              child: Column(
                children: [
                  Obx(
                    () => SizedBox(
                      height: 140,
                      child: controller.vehiclePhoto.value == null
                          ? CachedNetworkImage(
                              imageUrl:
                                  controller.driverInfo?.vehiclePhoto ?? "",
                              imageBuilder: (context, imageProvider) =>
                                  Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: imageProvider,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              placeholder: (context, url) =>
                                  CircularProgressIndicator(),
                              errorWidget: (context, url, error) {
                                Log().d("Error $error");
                                return Image.asset(
                                    Assets.images.icVehicleLogo.path);
                              },
                            )
                          : Image.file(
                              controller.vehiclePhoto.value!,
                              fit: BoxFit.contain,
                            ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  OutlinedButton(
                    onPressed: _pickVehiclePhoto,
                    style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 5,
                          bottom: 5,
                        ),
                        side: BorderSide(
                          color: AppColor.green200,
                        )),
                    child: Text(
                      addPhoto.tr,
                      style: TextStyle(
                        color: AppColor.green200,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickVehiclePhoto() async {
    var source = await showImagePickerDialog();
    if (ImageSource.camera == source) {
      controller.vehiclePhoto.value = null;
      await controller.pickFromCamera(
          outputFileName: "vehicle_photo",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.vehiclePhoto.value = outFile;
            }
          });
    } else if (ImageSource.gallery == source) {
      controller.vehiclePhoto.value = null;
      await controller.pickFromGallery(
          outputFileName: "vehicle_photo",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.vehiclePhoto.value = outFile;
              imageCache.clear();
            }
          });
    }
  }

  void _confirmVehiclePhoto() {
    if (controller.vehiclePhoto.value == null &&
        controller.driverInfo?.vehiclePhoto == null) {
      showErrorSnackBar(vehiclePhoto.tr, requiredTxt.tr);
      return;
    }
    controller.vehiclePhotoVerificationStatus.value = true;
    Get.back();
  }
}
