import 'package:get/get.dart';

import '../controller/deposit_controller.dart';

class DepositBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DepositController>(
          () => DepositController(),
    );
  }
}