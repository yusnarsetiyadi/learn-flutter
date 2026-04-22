import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../common/ui.dart';
import '../../../models/midtrans_model.dart';
import '../../../models/user_model.dart';
import '../../../repositories/topup_repository.dart';
import '../../../repositories/user_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../services/auth_service.dart';

class DepositController extends GetxController {
  GlobalKey<FormState> topupFormKey;
  final amount = 0.0.obs;
  final id_wallet = "".obs;
  final loading = false.obs;

  TopUpRepository _topupRepository;
  
  DepositController() {
    _topupRepository = TopUpRepository();
  }

  @override
  void onInit() {
    id_wallet.value = Get.arguments["id_wallet"];
    super.onInit();
  }
  
  void topup() async {
    Get.focusScope.unfocus();
    if (topupFormKey.currentState.validate()) {
      topupFormKey.currentState.save();
      loading.value = true;
      if (amount.value >= 10000) {
        try {
          Midtrans midtrans = await _topupRepository.topup(amount.value, id_wallet.value);
          await Get.toNamed(Routes.MIDTRANS, arguments: {"redirect_url": midtrans.redirect_url});
          loading.value = false;
        } catch (e) {
          loading.value = false;
          Get.showSnackbar(Ui.ErrorSnackBar(message: "Error ${e.toString()}"));
        }
      }
      else {
        loading.value = false;
        Get.showSnackbar(Ui.ErrorSnackBar(message: "Minimal Top Up Rp.10000".tr));
      }
    }
  }
}