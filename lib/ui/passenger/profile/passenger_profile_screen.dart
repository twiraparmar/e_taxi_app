import 'package:avees/app/app_controller.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/driver/home/driver_home_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/colors.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/fonts.gen.dart';
import '../../../utils/logger.dart';
import '../home/home_controller.dart';

class PassengerProfileScreen extends StatelessWidget {
  final AppController appController = Get.find();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  dynamic homeController;

  PassengerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (appController.loggedInUser != null) {
      Log().d("user ${appController.loggedInUser}");
      if (appController.loggedInUser!.phone != null) {
        _phoneController.text = appController.loggedInUser!.phone!
            .replaceAll(appController.loggedInUser!.phoneCountryCode!, "");
      }
      if (appController.loggedInUser!.email != null) {
        _emailController.text = appController.loggedInUser!.email!;
      }
      _firstNameController.text = appController.loggedInUser!.firstName;
      _lastNameController.text = appController.loggedInUser!.lastName;
      if (appController.loggedInUser!.activeAsDriver) {
        homeController = Get.find<DriverHomeController>();
      } else {
        homeController = Get.find<HomeController>();
      }
    }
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
                      CachedNetworkImage(
                        height: 120,
                        width: 120,
                        imageUrl:
                            appController.loggedInUser?.profilePhoto ?? "",
                        imageBuilder: (context, imageProvider) => Container(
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
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Center(
                        child: Obx(
                          () => Text(
                            "${homeController.myRating.value?.ratingAsUser ?? 0} \u2B50",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: FontFamily.manrope,
                              fontWeight: FontWeight.bold,
                            ),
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
                  enabled: false,
                  keyboardType: TextInputType.name,
                  controller: _firstNameController,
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
                  enabled: false,
                  keyboardType: TextInputType.name,
                  controller: _lastNameController,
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
                              enabled: false,
                              padding: EdgeInsets.zero,
                              textStyle: TextStyle(
                                fontFamily: FontFamily.manrope,
                              ),
                              initialSelection: appController
                                      .loggedInUser?.phoneCountryCode ??
                                  "+591",
                              showCountryOnly: false,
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
                              controller: _phoneController,
                              enabled: false,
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
                  enabled: false,
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
