import 'dart:async';
import 'dart:io';

import 'package:avees/app/app_routes.dart';
import 'package:avees/data/firebase/firebase_auth_service.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/user_data_model.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/common/crop_image/crop_image_screen.dart';
import 'package:avees/utils/constants.dart';
import 'package:avees/utils/dialog_utils.dart';
import 'package:avees/utils/logger.dart';
import 'package:avees/utils/shared_preference_utils.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class AuthController extends GetxController {
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  final Duration _interval = Duration(seconds: 1);
  CountryCode _countryCode = CountryCode(code: 'BO', dialCode: '+591');
  String? verificationId;
  int? forceResendingToken;
  bool isPhoneAuth = false;
  Timer? _timer;
  var hasResend = false.obs;
  var timeLeft = 60.obs;
  var shouldResend = false.obs;
  var continueToOtpEnabled = false.obs;
  var continueToOtpVerificationEnabled = false.obs;
  var otpCode = "".obs;
  Rx<File?> profilePhoto = Rx<File?>(null);
  String? firebaseUid;
  String? firebaseIdToken;
  String? firebaseEmail;
  String? firebasePhone;

  void startCountDown() {
    shouldResend.value = false;
    timeLeft.value = 60;
    _timer = Timer.periodic(_interval, (timer) {
      if (timeLeft.value == 0) {
        shouldResend.value = true;
        timer.cancel();
        _timer = null;
      } else {
        timeLeft.value--;
      }
    });
  }

  void stopCountDown() {
    _timer?.cancel();
    _timer = null;
  }

  void onCountrySelectionChanged(CountryCode cc) {
    _countryCode = cc;
  }

  void onMobileNumberChanged(String number) {
    continueToOtpEnabled.value = number.length > 5;
  }

  void onOtpCodeChanged(String code) {
    otpCode.value = code;
    continueToOtpVerificationEnabled.value = code.length == 6;
  }

  void resetOtp() {
    onOtpCodeChanged("");
  }

  String getCompletePhoneNumber() {
    return "${_countryCode.dialCode}${mobileNumberController.text}";
  }

  String getSelectedCountryCode() {
    return _countryCode.dialCode ?? "+591";
  }

  // Method to pick an image from the camera
  Future<void> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      maxHeight: 1280,
      maxWidth: 720,
    );
    if (image != null) {
      await _onImagePicked(image);
    }
  }

  // Method to pick an image from the gallery
  Future<void> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: maxImageHeight,
      maxWidth: maxImageWidth,
    );
    if (image != null) {
      await _onImagePicked(image);
    }
  }

  Future<void> _onImagePicked(XFile image) async {
    Get.to(() => ImageCropScreen(
          title: "Crop Image",
          inputImageFilePath: image.path,
          outFileName: "profile_img",
          cropCallback: (isSuccess, outputFile) {
            profilePhoto.value = outputFile;
            if (!isSuccess) {
              showInfoSnackBar(errorFailed.tr, "Unexpected error");
            }
          },
        ));
  }

  Future<void> signInWithGoogle() async {
    showLoadingDialog(title: signingIn.tr, message: pleaseWait.tr);
    var userCredential = await FirebaseAuthService.signInWithGoogle();
    if (userCredential == null) {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, errorUserNotFound.tr);
    } else {
      Log().d("SignInWith google success ${userCredential.user}");
      if (userCredential.user?.email != null) {
        Log().d("SignInWith google set email");
        emailController.text = userCredential.user!.email!;
      }
      isPhoneAuth = false;
      firebaseUid = userCredential.user?.uid;
      firebaseIdToken = await userCredential.user?.getIdToken();
      firebaseEmail = userCredential.user?.email;
      firebasePhone = userCredential.user?.phoneNumber;
      loginUser();
    }
  }

  Future<void> verifyPhoneNumber() async {
    if (!shouldResend.value) {
      verificationId = null;
      forceResendingToken = null;
    }
    showLoadingDialog(title: verifyPhone.tr, message: pleaseWait.tr);
    await FirebaseAuthService.verifyPhoneNumber(
      phoneNumber: getCompletePhoneNumber(),
      verificationCompleted: (credential) {
        _verificationComplete(credential);
      },
      verificationFailed: (exception) {
        Log().d("verifyPhoneNumber >> $exception");
        dismissDialog();
        showErrorSnackBar(errorFailed.tr,
            "Error Code: ${exception.code} - ${exception.message}");
      },
      codeSent: (verificationId, forceResendingToken) {
        this.verificationId = verificationId;
        this.forceResendingToken = forceResendingToken;
        dismissDialog();
        Get.toNamed(AppRoute.verifyOtp);
        resetOtp();
        startCountDown();
      },
    );
  }

  void verifyOtp() async {
    showLoadingDialog(title: verifyPhone.tr, message: pleaseWait.tr);
    var userCredential = await FirebaseAuthService.signInWithPhoneNumber(
        verificationId ?? "", otpCode.value);
    if (userCredential == null) {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, errorUserNotFound.tr);
    } else {
      Log().d("Phone verification complete ${userCredential.user?.uid}");
      dismissDialog();
      var email = userCredential.user?.email ?? "";
      if (email.isNotEmpty) {
        emailController.text = email;
      }
      isPhoneAuth = true;
      firebaseUid = userCredential.user?.uid;
      firebaseIdToken = await userCredential.user?.getIdToken();
      firebaseEmail = userCredential.user?.email;
      firebasePhone = userCredential.user?.phoneNumber;
      loginUser();
    }
  }

  Future<void> _verificationComplete(PhoneAuthCredential credential) async {
    var userCredential =
        await FirebaseAuthService.signInWithCredential(credential);
    if (userCredential == null) {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, errorUserNotFound.tr);
    } else {
      Log().d("Phone verification complete ${userCredential.user}");
      dismissDialog();
      var email = userCredential.user?.email ?? "";
      if (email.isNotEmpty) {
        emailController.text = email;
      }
      isPhoneAuth = true;
      firebaseUid = userCredential.user?.uid;
      firebaseIdToken = await userCredential.user?.getIdToken();
      firebaseEmail = userCredential.user?.email;
      firebasePhone = userCredential.user?.phoneNumber;
      loginUser();
    }
  }

  void resendCode(PhoneAuthCredential credential) {
    verifyPhoneNumber();
  }

  Future<void> registerUser() async {
    var firstName = firstNameController.text;
    var lastName = lastNameController.text;
    var email = emailController.text;
    String phone = mobileNumberController.text;
    String phoneCountryCode = phone.isNotEmpty ? getSelectedCountryCode() : "";
    String signupWith = isPhoneAuth ? "phone" : "google";

    showLoadingDialog();
    var response = await AppRepository.instance.registerUser(
        firebaseUid ?? "",
        firebaseIdToken ?? "",
        firstName,
        lastName,
        email,
        phone,
        phoneCountryCode,
        signupWith,
        profilePhoto.value);
    if (response.isSuccessful) {
      if (response.response?.data != null) {
        saveCredentials(response.response!.data!);
      }
      dismissDialog();
      Get.offAllNamed(AppRoute.locationPermission);
    } else {
      dismissDialog();
      showErrorSnackBar(errorFailed.tr, "Error Code: ${response.exception}");
    }
  }

  Future<void> loginUser() async {
    var response = await AppRepository.instance.loginUser(firebaseUid ?? "",
        firebaseIdToken ?? "", firebaseEmail ?? "", firebasePhone ?? "");
    if (response.isSuccessful) {
      if (response.response?.data != null) {
        UserData userData = response.response!.data!;
        if (!userData.user.isBanned) {
          saveCredentials(userData);
          dismissDialog();
          if (await Permission.location.status.isGranted) {
            Get.offNamed(AppRoute.home);
          } else {
            Get.offNamed(AppRoute.locationPermission);
          }
        } else {
          dismissDialog();
          showErrorSnackBar("Account locked", "Please contact support");
          return;
        }
      } else {
        dismissDialog();
        showErrorSnackBar(errorFailed.tr, "Please contact support");
      }
    } else {
      dismissDialog();
      if (response.httpStatusCode == 401) {
        Get.offNamed(AppRoute.createUser);
      } else {
        await FirebaseAuthService.signOut();
        showErrorSnackBar(errorFailed.tr, "Error Code: ${response.exception}");
      }
    }
  }

  void saveCredentials(UserData userData) {
    SharedPreferenceService.instance.setCurrentUser(userData.user.toJson());
    SharedPreferenceService.instance.setToken(userData.accessToken);
  }

  @override
  void dispose() {
    stopCountDown();
    disposeTextEditingControllers();
    super.dispose();
  }

  void disposeTextEditingControllers() {
    mobileNumberController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
  }
}
