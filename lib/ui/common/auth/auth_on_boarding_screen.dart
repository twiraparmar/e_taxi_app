import 'package:avees/app/app_routes.dart';
import 'package:avees/app/colors.dart';
import 'package:avees/data/firebase/firebase_auth_service.dart';
import 'package:avees/gen/assets.gen.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/ui/common/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthOnBoardingScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());

  AuthOnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((time) {
      FirebaseAuthService.signOut();
    });
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(Assets.images.icAuthOnBoard.path),
              SizedBox(
                height: 25,
              ),
              // Padding(
              //   padding: EdgeInsets.only(
              //     left: 20,
              //     right: 20,
              //   ),
              //   child: ElevatedButton(
              //     onPressed: () {
              //       Get.toNamed(AppRoute.phoneAuth);
              //     },
              //     style: ElevatedButton.styleFrom(
              //         backgroundColor: AppColor.primary,
              //         shape: RoundedRectangleBorder(
              //           borderRadius: BorderRadius.all(Radius.circular(10)),
              //         )),
              //     child: Row(
              //       crossAxisAlignment: CrossAxisAlignment.center,
              //       mainAxisSize: MainAxisSize.min,
              //       children: [
              //         Image.asset(
              //           Assets.images.icLogoPhoneOtp.path,
              //           height: 24,
              //         ),
              //         SizedBox(
              //           width: 10,
              //         ),
              //         Flexible(
              //           child: Text(
              //             continueWithPhone.tr,
              //             overflow: TextOverflow.ellipsis,
              //             style: TextStyle(
              //               color: Colors.white,
              //               fontWeight: FontWeight.bold,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              // SizedBox(
              //   height: 10,
              // ),
              Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                ),
                child: ElevatedButton(
                  onPressed: () {
                    authController.signInWithGoogle();
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.neural200,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      )),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        Assets.images.icLogoGoogle.path,
                        height: 20,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Flexible(
                        child: Text(
                          continueWithGoogle.tr,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColor.neural700,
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
        ),
      ),
    );
  }
}
