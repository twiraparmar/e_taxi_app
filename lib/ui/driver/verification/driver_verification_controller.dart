import 'dart:io';

import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/utils/functions_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/repository/response_models/driver_model.dart';
import '../../../data/repository/response_models/user_model.dart';
import '../../../strings/string_keys.dart';
import '../../../utils/constants.dart';
import '../../../utils/dialog_utils.dart';
import '../../../utils/logger.dart';
import '../../../utils/shared_preference_utils.dart';
import '../../../utils/snackbar_utils.dart';
import '../../common/crop_image/crop_image_screen.dart';
import '../../common/crop_image/image_crop_callback.dart';

class DriverVerificationController extends GetxController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController drivingLicenseNumberController =
      TextEditingController();
  final TextEditingController carNumberPlateController =
      TextEditingController();
  final TextEditingController vehicleBMCController = TextEditingController();
  final TextEditingController vehicleManufactureYearController =
      TextEditingController();
  final ImagePicker _picker = ImagePicker();
  var isLoadingDriverInfo = false.obs;
  var basicInfoVerificationStatus = false.obs;
  var drivingLicenseVerificationStatus = false.obs;
  var vehicleInformationVerificationStatus = false.obs;
  var vehiclePhotoVerificationStatus = false.obs;
  var soatStatus = false.obs;
  var isEmailEditable = true.obs;
  final Rx<Driver?> _driverInfo = Rx<Driver?>(null);
  Rx<String> selectedBirthDate = Rx<String>("__/__/____");
  Rx<String> selectedLicenseExpiryDate = Rx<String>("__/__/____");
  Rx<File?> profilePhoto = Rx<File?>(null);
  Rx<File?> drivingLicenseFront = Rx<File?>(null);
  Rx<File?> drivingLicenseBack = Rx<File?>(null);
  Rx<File?> soatPhoto = Rx<File?>(null);
  Rx<File?> vehiclePhoto = Rx<File?>(null);

  Driver? get driverInfo => _driverInfo.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    loadDriverBasicInformation();
    await fetchDriverInformation();
    loadDrivingLicenseStatus();
    updateVehicleInformationStatus();
  }

  @override
  void dispose() {
    super.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    drivingLicenseNumberController.dispose();
    carNumberPlateController.dispose();
    vehicleManufactureYearController.dispose();
  }

  // Method to pick an image from the camera
  Future<void> pickFromCamera({
    required String outputFileName,
    double? cropAspectRatio,
    OnImageCropDone? callback,
  }) async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      maxHeight: maxImageHeight,
      maxWidth: maxImageWidth,
    );
    if (image != null) {
      _onImagePicked(
          image: image,
          outputFileName: outputFileName,
          callback: callback,
          cropAspectRatio: cropAspectRatio);
    }
  }

  // Method to pick an image from the gallery
  Future<void> pickFromGallery({
    required String outputFileName,
    double? cropAspectRatio,
    OnImageCropDone? callback,
  }) async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: maxImageHeight,
      maxWidth: maxImageWidth,
    );
    if (image != null) {
      _onImagePicked(
        image: image,
        outputFileName: outputFileName,
        callback: callback,
        cropAspectRatio: cropAspectRatio,
      );
    }
  }

  void _onImagePicked({
    required XFile image,
    required String outputFileName,
    OnImageCropDone? callback,
    double? cropAspectRatio,
  }) {
    Log().d("Image picked >> opening cropping screen");
    Get.to(
      () => ImageCropScreen(
        title: "Crop Image",
        inputImageFilePath: image.path,
        outFileName: outputFileName,
        cropCallback: callback,
        aspectRatio: cropAspectRatio,
      ),
    );
  }

  void loadDriverBasicInformation() {
    AppController appController = Get.find();
    if (appController.loggedInUser != null) {
      var user = appController.loggedInUser!;
      firstNameController.text = user.firstName;
      lastNameController.text = user.lastName;
      emailController.text = user.email ?? "";
      if (!isNullOrEmpty(user.dob)) {
        selectedBirthDate.value = formatDate(user.dob!);
      }
      isEmailEditable.value =
          appController.loggedInUser?.signupWith != "google";
      updateBasicInfoStatus(user);
    }
  }

  void loadDrivingLicenseStatus() {
    if (driverInfo != null) {
      drivingLicenseVerificationStatus.value =
          !isNullOrEmpty(driverInfo!.licenseNumber) &&
              !isNullOrEmpty(driverInfo!.licenseExpiryDate) &&
              !isNullOrEmpty(driverInfo!.drivingLicenseFront) &&
              !isNullOrEmpty(driverInfo!.drivingLicenseBack);
    }
  }

  Future<void> fetchDriverInformation() async {
    isLoadingDriverInfo.value = true;
    AppController appController = Get.find();
    var apiTask = await AppRepository.instance
        .fetchDriverInformation(appController.getBearerToken());
    if (apiTask.isSuccessful) {
      _driverInfo.value = apiTask.response?.data;
      drivingLicenseNumberController.text = driverInfo?.licenseNumber ?? "";
      selectedLicenseExpiryDate.value = formatDate(
          driverInfo?.licenseExpiryDate ?? selectedLicenseExpiryDate.value);
      soatStatus.value = !isNullOrEmpty(driverInfo?.soatPhoto);
      vehicleBMCController.text = driverInfo?.vehicleBrand ?? "";
      carNumberPlateController.text = driverInfo?.vehicleNumber ?? "";
      vehicleManufactureYearController.text =
          "${driverInfo?.vehicleManufactureYear ?? ""}";
    }
    isLoadingDriverInfo.value = false;
  }

  void updateBasicInfoStatus(User user) {
    basicInfoVerificationStatus.value = !isNullOrEmpty(user.firstName) &&
        !isNullOrEmpty(user.lastName) &&
        !isNullOrEmpty(user.profilePhoto) &&
        !isNullOrEmpty(user.dob);
  }

  void updateVehicleInformationStatus() {
    if (driverInfo == null) {
      vehiclePhotoVerificationStatus.value = false;
    } else {
      vehiclePhotoVerificationStatus.value =
          vehicleInformationVerificationStatus.value =
              !isNullOrEmpty(driverInfo!.vehicleBrand) &&
                  !isNullOrEmpty(driverInfo!.vehicleNumber) &&
                  !isNullOrEmpty(driverInfo!.vehicleType) &&
                  driverInfo!.vehicleManufactureYear != null &&
                  !isNullOrEmpty(driverInfo!.vehiclePhoto);
    }
  }

  void updateInformationStatus() {
    if (driverInfo != null) {}
  }

  Future<void> updateDriverProfile() async {
    var firstName = firstNameController.text;
    var lastName = lastNameController.text;
    var email = emailController.text;
    var dob = selectedBirthDate.value;
    if (firstName.isEmpty) {
      showErrorSnackBar(firstName.tr, requiredTxt.tr);
      return;
    }
    if (lastName.isEmpty) {
      showErrorSnackBar(lastName.tr, requiredTxt.tr);
      return;
    }
    if (!isValidDate(dob)) {
      showErrorSnackBar(birthdate.tr, requiredTxt.tr);
      return;
    }

    AppController appController = Get.find();
    if (appController.loggedInUser?.profilePhoto == null &&
        profilePhoto.value == null) {
      showErrorSnackBar(photoTxt.tr, requiredTxt.tr);
      return;
    }
    showLoadingDialog();
    var response = await AppRepository.instance.updateDriverProfile(
        appController.getBearerToken(),
        firstName,
        lastName,
        email,
        dob,
        profilePhoto.value);
    if (response.isSuccessful) {
      if (response.response?.data != null) {
        var user = response.response!.data!;
        SharedPreferenceService.instance.setCurrentUser(user.toJson());
        basicInfoVerificationStatus.value = true;
        updateBasicInfoStatus(user);
      }
      dismissDialog();
      Get.back();
    } else {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, "Error Code: ${response.exception}");
    }
  }

  Future<void> updateDrivingLicense() async {
    var licenseNumber = drivingLicenseNumberController.text;
    var licenseExpiryDate = selectedLicenseExpiryDate.value;
    if (licenseNumber.isEmpty) {
      showErrorSnackBar(licensePlateNumber.tr, requiredTxt.tr);
      return;
    }
    if (drivingLicenseFront.value == null &&
        driverInfo?.drivingLicenseFront == null) {
      showErrorSnackBar(drivingLicenseImgFront.tr, requiredTxt.tr);
      return;
    }
    if (drivingLicenseBack.value == null &&
        driverInfo?.drivingLicenseBack == null) {
      showErrorSnackBar(drivingLicenseImgBack.tr, requiredTxt.tr);
      return;
    }
    if (licenseExpiryDate.isEmpty) {
      showErrorSnackBar(drivingLicenseExpDate.tr, requiredTxt.tr);
      return;
    }

    AppController appController = Get.find();

    showLoadingDialog();
    var response = await AppRepository.instance.updateDrivingLicense(
        appController.getBearerToken(),
        licenseNumber,
        licenseExpiryDate,
        drivingLicenseFront.value,
        drivingLicenseBack.value);
    if (response.isSuccessful) {
      if (response.response?.data != null) {
        _driverInfo.value = response.response!.data!;
        drivingLicenseVerificationStatus.value = true;
      }
      dismissDialog();
      Get.back();
    } else {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, "Error Code: ${response.exception}");
    }
  }

  Future<void> updateDriverSoatPhoto() async {
    if (soatPhoto.value == null && driverInfo?.soatPhoto == null) {
      showErrorSnackBar(drivingLicenseImgBack.tr, requiredTxt.tr);
      return;
    }

    AppController appController = Get.find();

    showLoadingDialog();
    var response = await AppRepository.instance
        .updateDriverSoatPhoto(appController.getBearerToken(), soatPhoto.value);
    if (response.isSuccessful) {
      if (response.response?.data != null) {
        _driverInfo.value = response.response!.data!;
        soatStatus.value = true;
      }
      dismissDialog();
      Get.back();
    } else {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, "Error Code: ${response.exception}");
    }
  }

  Future<void> updateVehicleInformation() async {
    var vehicleBmc = vehicleBMCController.text;
    if (vehicleBmc.isEmpty) {
      showErrorSnackBar(brand.tr, requiredTxt.tr);
      return;
    }
    var vehicleNumber = carNumberPlateController.text;
    if (vehicleNumber.isEmpty) {
      showErrorSnackBar(licensePlateNumber.tr, requiredTxt.tr);
      return;
    }

    var yearTxt = vehicleManufactureYearController.text;

    if (yearTxt.isEmpty) {
      showErrorSnackBar(vehicleManufactureYear.tr, requiredTxt.tr);
      return;
    }

    if (!vehiclePhotoVerificationStatus.value) {
      showErrorSnackBar(verifyPhone.tr, requiredTxt.tr);
      return;
    }
    var year = int.parse(yearTxt);

    AppController appController = Get.find();

    showLoadingDialog();
    var vehicleType = SharedPreferenceService.instance.getDriverVehicleType();
    var response = await AppRepository.instance.updateVehicleInformation(
        appController.getBearerToken(),
        vehicleType.name,
        vehicleBmc,
        vehicleNumber,
        year,
        vehiclePhoto.value);
    if (response.isSuccessful) {
      if (response.response?.data != null) {
        _driverInfo.value = response.response!.data!;
        vehicleInformationVerificationStatus.value = true;
      }
      dismissDialog();
      Get.back();
    } else {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, "Error Code: ${response.exception}");
    }
  }

  Future<void> confirmSubmission() async {
    AppController appController = Get.find();
    showLoadingDialog();
    var response = await AppRepository.instance
        .validateDriverDocumentSubmission(appController.getBearerToken());
    if (response.isSuccessful) {
      if (response.response!.success) {
        _driverInfo.value = response.response!.data!;
        var currentUser = SharedPreferenceService.instance.getCurrentUser();
        if (currentUser != null) {
          currentUser['is_driver'] = true;
          await SharedPreferenceService.instance.setCurrentUser(currentUser);
          Log().d("Document submitted and user updated");
        }
        dismissDialog();
        showSuccessSnackBar(
            "Success", "Your documents are submitted successfully");
        Future.delayed(Duration(seconds: 2)).then((_) {
          Get.offAllNamed(AppRoute.home);
        });
      }
    } else {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, "Error Code: ${response.exception}");
    }
  }
}
