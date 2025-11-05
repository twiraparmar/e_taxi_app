import 'package:avees/utils/shared_preference_utils.dart';
import 'package:get/get.dart';

import 'payment_method.dart';

class PaymentMethodController extends GetxController {
  final _paymentMethod = PaymentMethod.cash.obs;

  get paymentMethod => _paymentMethod;

  @override
  void onInit(){
    super.onInit();
    _paymentMethod.value = SharedPreferenceService.instance.getPaymentMethod();
  }

  Future<void> onChangePaymentMethod(PaymentMethod method) async {
    _paymentMethod.value = method;
    await SharedPreferenceService.instance.setPaymentMethod(method);
  }
}
