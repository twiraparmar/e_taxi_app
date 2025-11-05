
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

class BasicInformationScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final DriverVerificationController controller = Get.find();

  BasicInformationScreen({super.key});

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
                basicInformation.tr,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20.0, bottom: 10.0),
                child: Center(
                  child: Column(
                    children: [
                      Obx(
                        () => ClipRRect(
                          clipBehavior: Clip.hardEdge,
                          borderRadius:
                              BorderRadius.all(Radius.circular(100.0)),
                          child: controller.profilePhoto.value == null
                              ? CachedNetworkImage(
                                  height: 120,
                                  width: 120,
                                  imageUrl: appController
                                          .loggedInUser?.profilePhoto ??
                                      "",
                                  imageBuilder: (context, imageProvider) =>
                                      Container(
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
                                )
                              : Image.file(
                                  controller.profilePhoto.value!,
                                  height: 120,
                                  width: 120,
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      OutlinedButton(
                        onPressed: _pickProfilePhoto,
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
              Text(
                firstName.tr,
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
                    hintText: writeYourFirstName.tr,
                  ),
                  keyboardType: TextInputType.name,
                  controller: controller.firstNameController,
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                lastName.tr,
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
                    hintText: writeYourLastName.tr,
                  ),
                  keyboardType: TextInputType.name,
                  controller: controller.lastNameController,
                ),
              ),
              Text(
                birthdate.tr,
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
                          controller.selectedBirthDate.value,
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
              Text(
                emailOptional.tr,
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
                child: Obx(
                  () => TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.emailController,
                    enabled: controller.isEmailEditable.value,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                ),
                child: ElevatedButton(
                  onPressed: controller.updateDriverProfile,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      )),
                  child: Text(
                    basicInfoBtn.tr,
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
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
      barrierDismissible: false,
    );
    if (selectedDateTime != null) {
      controller.selectedBirthDate.value =
          DateFormat('dd/MM/yyyy').format(selectedDateTime);
    } else {
      controller.selectedBirthDate.value = "__/__/____";
    }

    Log().d("selected ${controller.selectedBirthDate.value}");
  }

  Future<void> _pickProfilePhoto() async {
    var source = await showImagePickerDialog();
    if (ImageSource.camera == source) {
      controller.profilePhoto.value = null;
      await controller.pickFromCamera(
          outputFileName: "profile_photo",
          cropAspectRatio: 1,
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.profilePhoto.value = outFile;
            }
          });
    } else if (ImageSource.gallery == source) {
      controller.profilePhoto.value = null;
      await controller.pickFromGallery(
          outputFileName: "profile_photo",
          cropAspectRatio: 1,
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              bool needRefresh = controller.profilePhoto.value != null;
              controller.profilePhoto.value = outFile;
              imageCache.clear();
              if (needRefresh) {
                controller.profilePhoto.refresh();
              }
            }
          });
    }
  }
}
