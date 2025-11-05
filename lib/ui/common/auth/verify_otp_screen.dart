import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/common/auth/auth_controller.dart';
import 'package:avees/ui/widgets/otp_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/colors.dart';

class VerifyOtpScreen extends StatelessWidget {
  final AuthController authController = Get.find();

  VerifyOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          authController.stopCountDown();
        }
      },
      child: Scaffold(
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
            children: [
              Text(
                verificationCode.tr,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              RichText(
                text: TextSpan(
                  text: verificationCodeSentTo.tr,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                        text: authController.getCompletePhoneNumber(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                ),
                child: OtpInput(
                  cellCount: 6,
                  onCodeChanged: (code) {
                    authController.onOtpCodeChanged(code);
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                ),
                child: GestureDetector(
                  onTap: () {},
                  child: Obx(
                    () => Visibility(
                      visible: !authController.hasResend.value,
                      child: Text(
                        authController.timeLeft.value > 0
                            ? codeResendTimeRemaining.trArgs(
                                ["${authController.timeLeft.value}"],
                              )
                            : resendCodeMsg.tr,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: authController.timeLeft.value > 0
                              ? Colors.black
                              : AppColor.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(child: Container()),
              Padding(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                ),
                child: Obx(
                  () => ElevatedButton(
                    onPressed:
                        authController.continueToOtpVerificationEnabled.value
                            ? () {
                                authController.verifyOtp();
                              }
                            : null,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
