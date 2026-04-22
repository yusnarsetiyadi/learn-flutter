import 'package:get/get.dart';

import '../controller/withdraw_controller.dart';

class WithdrawBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WithdrawController>(
            () => WithdrawController()
    );
  }

}