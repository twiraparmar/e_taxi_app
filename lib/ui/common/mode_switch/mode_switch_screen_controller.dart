import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/utils/dialog_utils.dart';
import 'package:avees/utils/shared_preference_utils.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:get/get.dart';

class ModeSwitchScreenController extends GetxController {
  var isDriver = false.obs;
  var isSuccess = false.obs;

  Future<void> changeUserMode(String token, int isDriver) async {
    showLoadingDialog();
    var task = await AppRepository.instance.changeUserMode(token, isDriver);

    dismissDialog();
    if (task.isSuccessful) {
      var user = task.response!.data;
      await SharedPreferenceService.instance.setCurrentUser(user!.toJson());
      this.isDriver.value = user.activeAsDriver;
      isSuccess.value = true;
      showSuccessSnackBar(modeChangeTitle.tr, modeChangeBody.tr);
    } else {
      isSuccess.value = false;
      showErrorSnackBar(
          errorFailed.tr, task.response?.message ?? "You are not eligible");
    }
  }
}
