import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../common/ui.dart';
import '../../../models/midtrans_bank_model.dart';
import '../../../repositories/midtrans_bank_repository.dart';
import '../../../repositories/withdraw_repository.dart';
import '../../../routes/app_routes.dart';

class WithdrawController extends GetxController {
  GlobalKey<FormState> withdrawFormKey;
  final midtransBanks = <MidtransBank>[].obs;
  final amount = 0.0.obs;
  final max_amount = 0.0.obs;
  final id_wallet = "".obs;
  final bank = "".obs;
  final rekening = 0.0.obs;
  final loading = false.obs;

  WithdrawRepository _withdrawRepository;
  MidtransBankRepository _midtransBankRepository;

  WithdrawController() {
    _withdrawRepository = WithdrawRepository();
    _midtransBankRepository = MidtransBankRepository();
  }

  @override
  void onInit() async {
    print(Get.arguments["max_amount"]);
    id_wallet.value = Get.arguments["id_wallet"];
    max_amount.value = Get.arguments["max_amount"];
    bank.value = Get.arguments["bank"];
    rekening.value = Get.arguments["rekening"];
    await getMidtransBanks();
    super.onInit();
  }

  void withdraw() async {
    Get.focusScope.unfocus();
    if (withdrawFormKey.currentState.validate()) {
      withdrawFormKey.currentState.save();
      try {
        loading.value = true;
        if (amount.value > max_amount.value) {
          loading.value = false;
          Get.showSnackbar(Ui.ErrorSnackBar(message: "Saldo tidak cukup".tr));
        } else if (amount.value < 10000) {
          loading.value = false;
          Get.showSnackbar(Ui.ErrorSnackBar(message: "Nominal minimal Rp10.000".tr));
        } else if (rekening.toInt().toString().length < 6) {
          loading.value = false;
          Get.showSnackbar(Ui.ErrorSnackBar(message: "Nomor rekening tidak valid".tr));
        } else {
          await _withdrawRepository.withdraw(
              amount.value, id_wallet.value, rekening.toInt(), bank.toString());
          Get.showSnackbar(Ui.SuccessSnackBar(message: "Withdraw Success".tr));
          loading.value = false;
          Timer(Duration(seconds: 3), () {
            Get.offAndToNamed(Routes.WALLETS);
          });
        }
      } catch (e) {
        loading.value = false;
        Get.showSnackbar(Ui.ErrorSnackBar(message: "${e.toString().substring(11)}"));
      }
    }
  }

  Future getMidtransBanks() async {
    try {
      midtransBanks.clear();
      midtransBanks.assignAll(await _midtransBankRepository.getAll());
    } catch (e) {
      // Get.showSnackbar(Ui.ErrorSnackBar(message: e.toString()));
    }
  }
}
