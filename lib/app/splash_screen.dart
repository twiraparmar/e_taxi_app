import 'package:avees/app/app_controller.dart';
import 'package:avees/app/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../gen/assets.gen.dart';

class SplashScreen extends StatelessWidget {
  final AppController appController = Get.put(AppController(), permanent: true);

  SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      var user = FirebaseAuth.instance.currentUser;
      if (user == null || appController.loggedInUser == null) {
        Future.delayed(Duration(seconds: 2))
            .then((_) => Get.offNamed(AppRoute.authOnBoard));
      } else {
        if (await Permission.location.status.isGranted) {
          // Either the permission was already granted before or the user just granted it.
          await appController.fetchOriginAddress();
          var isDriver = appController.loggedInUser?.activeAsDriver ?? false;
          Future.delayed(Duration(seconds: 2)).then((_) =>
              Get.offNamed(isDriver ? AppRoute.driverHome : AppRoute.home));
        } else {
          Future.delayed(Duration(seconds: 2))
              .then((_) => Get.offNamed(AppRoute.locationPermission));
        }
      }
    });
    return Scaffold(
      body: Container(
        color: Colors.black,
        child: Center(
          child: Image.asset(
            Assets.images.icLogo.path,
            height: 150,
          ),
        ),
      ),
    );
  }
}
