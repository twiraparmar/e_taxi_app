import 'package:avees/app/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../gen/fonts.gen.dart';
import '../strings/string_keys.dart';

void showLoadingDialog({title = "Processing", message = "Please wait..."}) {
  Get.defaultDialog(
    title: title,
    titleStyle: TextStyle(
      fontFamily: FontFamily.manrope,
      fontWeight: FontWeight.bold,
      overflow: TextOverflow.ellipsis,
      fontSize: 18,
    ),
    titlePadding: EdgeInsets.only(top: 10),
    contentPadding: EdgeInsets.only(
      left: 20,
      right: 20,
    ),
    barrierDismissible: false,
    onWillPop: () async => false,
    content: Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircularProgressIndicator(
          color: AppColor.primary,
        ),
        // Circular progress indicator
        const SizedBox(width: 16),
        // Add spacing between the indicator and the text
        Text(
          message,
          style: TextStyle(
            fontFamily: FontFamily.manrope,
            fontSize: 12,
          ),
        ),
        // Text to show beside the indicator
      ],
    ),
  );
}

void dismissDialog() {
  if (Get.isDialogOpen ?? false) {
    Get.back();
  }
}

Future<ImageSource?> showImagePickerDialog() async {
  return await Get.defaultDialog<ImageSource>(
    title: selectImage.tr,
    barrierDismissible: false,
    titleStyle: TextStyle(
      fontFamily: FontFamily.manrope,
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
    content: Column(
      children: [
        ListTile(
          leading: const Icon(Icons.camera_alt),
          title: Text(
            takePicture.tr,
            style: TextStyle(
              fontFamily: FontFamily.manrope,
              fontWeight: FontWeight.normal,
              fontSize: 16,
            ),
          ),
          onTap: () {
            Get.back(result: ImageSource.camera);
          },
        ),
        ListTile(
          leading: const Icon(Icons.photo),
          title: Text(
            pickGallery.tr,
            style: TextStyle(
              fontFamily: FontFamily.manrope,
              fontWeight: FontWeight.normal,
              fontSize: 16,
            ),
          ),
          onTap: () {
            Get.back(result: ImageSource.gallery);
          },
        ),
      ],
    ),
  );
}
