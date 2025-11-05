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

class SoatScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final DriverVerificationController controller = Get.find();

  SoatScreen({super.key});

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
              soat.tr.toUpperCase(),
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
            buildSoatPhotoWidget(),
            Expanded(child: Container()),
            Padding(
              padding: EdgeInsets.only(
                top: 20,
                bottom: 20,
              ),
              child: ElevatedButton(
                onPressed: controller.updateDriverSoatPhoto,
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

  Widget buildSoatPhotoWidget() {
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
              soatOptional.tr,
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
                      child: controller.soatPhoto.value == null
                          ? CachedNetworkImage(
                              imageUrl: controller.driverInfo?.soatPhoto ?? "",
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
                              controller.soatPhoto.value!,
                              fit: BoxFit.contain,
                            ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  OutlinedButton(
                    onPressed: _pickSoatPhoto,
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

  Future<void> _pickSoatPhoto() async {
    var source = await showImagePickerDialog();
    if (ImageSource.camera == source) {
      controller.soatPhoto.value = null;
      await controller.pickFromCamera(
          outputFileName: "soat_photo",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.soatPhoto.value = outFile;
            }
          });
    } else if (ImageSource.gallery == source) {
      controller.soatPhoto.value = null;
      await controller.pickFromGallery(
          outputFileName: "soat_photo",
          callback: (isSuccess, outFile) {
            if (isSuccess) {
              controller.soatPhoto.value = outFile;
              imageCache.clear();
            }
          });
    }
  }
}
