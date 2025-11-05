import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/common/auth/auth_controller.dart';
import 'package:avees/utils/functions_utils.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/fonts.gen.dart';

class CreateUserScreen extends StatelessWidget {
  final AuthController authController = Get.find();

  CreateUserScreen({super.key});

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
                myAccount.tr,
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
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: Color.fromRGBO(112, 112, 112, .3),
                            width: 2,
                          ),
                          //shape: BoxShape.rectangle,
                        ),
                        child: Obx(
                          () => ClipRRect(
                            clipBehavior: Clip.hardEdge,
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0)),
                            child: authController.profilePhoto.value == null
                                ? Image.asset(
                                    Assets.images.icUserPlaceholder.path,
                                    height: 200,
                                    fit: BoxFit.cover,
                                  )
                                : Image.file(
                                    authController.profilePhoto.value!,
                                    height: 200,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      OutlinedButton(
                        onPressed: () {
                          hideSoftKeyBoard();
                          showImagePickerDialog();
                        },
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
                    hintText: writeYourName.tr,
                  ),
                  keyboardType: TextInputType.name,
                  controller: authController.firstNameController,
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
                    hintText: writeYourName.tr,
                  ),
                  keyboardType: TextInputType.name,
                  controller: authController.lastNameController,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            countryCode.tr,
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
                            padding: EdgeInsets.zero,
                            child: CountryCodePicker(
                              enabled: !authController.isPhoneAuth,
                              padding: EdgeInsets.zero,
                              textStyle: TextStyle(
                                color: Colors.black,
                                fontFamily: FontFamily.manrope,
                              ),
                              initialSelection:
                                  authController.getSelectedCountryCode(),
                              showCountryOnly: false,
                              onChanged: (code) {
                                authController.onCountrySelectionChanged(code);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            mobileNumber.tr,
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
                                hintText: writeYourNumber.tr,
                              ),
                              keyboardType: TextInputType.phone,
                              controller: authController.mobileNumberController,
                              enabled: !authController.isPhoneAuth,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                email.tr,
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
                  ),
                  keyboardType: TextInputType.emailAddress,
                  controller: authController.emailController,
                  enabled: authController.isPhoneAuth,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                ),
                child: ElevatedButton(
                  onPressed: () {
                    authController.registerUser();
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      )),
                  child: Text(
                    continueTxt.tr,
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

  void showImagePickerDialog() {
    Get.defaultDialog(
      title: selectImage.tr,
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
              authController.pickFromCamera();
              Get.back(); // Close the dialog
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
              authController.pickFromGallery();
              Get.back(); // Close the dialog
            },
          ),
        ],
      ),
    );
  }
}
