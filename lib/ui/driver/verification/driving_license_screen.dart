import 'package:avees/app/app_controller.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/driver/verification/driver_verification_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/fonts.gen.dart';
import '../../../utils/dialog_utils.dart';
import '../../../utils/logger.dart';

class DrivingLicenseScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final DriverVerificationController controller = Get.find();

  DrivingLicenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                drivingLicense.tr,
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
              Text(
                drivingLicenseNumber.tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.fromBorderSide(
                    BorderSide(
                      color: AppColor.neural300,
                      width: 2.0,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(10),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    hintText: drivingLicenseNumberHint.tr,
                  ),
                  keyboardType: TextInputType.name,
                  controller: controller.drivingLicenseNumberController,
                ),
              ),
              SizedBox(
                height: 5,
              ),
              buildLicensePhotoFrontWidget(),
              SizedBox(
                height: 5,
              ),
              buildLicensePhotoBackWidget(),
              SizedBox(
                height: 5,
              ),
              Text(
                drivingLicenseExpDate.tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 5,
              ),
              GestureDetector(
                onTap: () {
                  _showDatePicker(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.neural300.withAlpha(100),
                    border: Border.fromBorderSide(
                      BorderSide(
                        color: AppColor.neural300,
                        width: 2.0,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.all(10),
                  child: Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.selectedLicenseExpiryDate.value,
                          style: TextStyle(
                            fontFamily: FontFamily.manrope,
                          ),
                        ),
                        SvgPicture.asset(Assets.svgs.icCaretDown),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                ),
                child: ElevatedButton(
                  onPressed: controller.updateDrivingLicense,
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
      ),
    );
  }

  Future<void> _showDatePicker(BuildContext context) async {
    var selectedDateTime = await showDatePicker(
      context: context,
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime.now().add(Duration(days: 9125)),
      //25 yrs
      initialDate: DateTime.now(),
      barrierDismissible: false,
    );
    if (selectedDateTime != null) {
      controller.selectedLicenseExpiryDate.value =
          DateFormat('dd/MM/yyyy').format(selectedDateTime);
    } else {
      controller.selectedLicenseExpiryDate.value = "__/__/____";
    }

    Log().d("selected ${controller.selectedLicenseExpiryDate.value}");
  }

  Widget buildLicensePhotoFrontWidget() {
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
              drivingLicenseImgFront.tr,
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
                      child: controller.drivingLicenseFront.value == null
                          ? CachedNetworkImage(
                              imageUrl:
                                  controller.driverInfo?.drivingLicenseFront ??
                                      "",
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
                                    Assets.images.icLicenseLogo.path);
                              },
                            )
                          : Image.file(
                              controller.drivingLicenseFront.value!,
                              fit: BoxFit.contain,
                            ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  OutlinedButton(
                    onPressed: _pickDrivingLicenseFront,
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

  Widget buildLicensePhotoBackWidget() {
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
              drivingLicenseImgBack.tr,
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
                      child: controller.drivingLicenseBack.value == null
                          ? CachedNetworkImage(
                              imageUrl:
                                  controller.driverInfo?.drivingLicenseBack ??
                                      "",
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
                                    Assets.images.icLicenseLogo.path);
                              },
                            )
                          : Image.file(
                              controller.drivingLicenseBack.value!,
                              fit: BoxFit.contain,
                            ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  OutlinedButton(
                    onPressed: _pickDrivingLicenseBack,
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

  Future<void> _pickDrivingLicenseFront() async {
    var source = await showImagePickerDialog();
    if (ImageSource.camera == source) {
      controller.drivingLicenseFront.value = null;
      await controller.pickFromCamera(
          outputFileName: "driving_license_front",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.drivingLicenseFront.value = outFile;
            }
          });
    } else if (ImageSource.gallery == source) {
      controller.drivingLicenseFront.value = null;
      await controller.pickFromGallery(
          outputFileName: "driving_license_front",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.drivingLicenseFront.value = outFile;
              imageCache.clear();
            }
          });
    }
  }

  Future<void> _pickDrivingLicenseBack() async {
    var source = await showImagePickerDialog();
    if (ImageSource.camera == source) {
      controller.drivingLicenseBack.value = null;
      await controller.pickFromCamera(
          outputFileName: "driving_license_back",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.drivingLicenseBack.value = outFile;
            }
          });
    } else if (ImageSource.gallery == source) {
      controller.drivingLicenseBack.value = null;
      await controller.pickFromGallery(
          outputFileName: "driving_license_back",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.drivingLicenseBack.value = outFile;
              imageCache.clear();
            }
          });
    }
  }
}
