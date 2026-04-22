import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:get_storage/get_storage.dart';

import '../../../models/midtrans_bank_model.dart';
import '../../global_widgets/block_button_widget.dart';
import '../../global_widgets/circular_loading_widget.dart';
import '../../global_widgets/text_field_widget.dart';
import '../../global_widgets/dropdown_search_widget.dart';
import '../controller/withdraw_controller.dart';

class WithdrawView extends GetView<WithdrawController> {
  @override
  Widget build(BuildContext context) {
    controller.withdrawFormKey = new GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Withdraw".tr,
          style: Get.textTheme.titleLarge,
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: new IconButton(
          icon: new Icon(Icons.arrow_back_ios, color: Get.theme.hintColor),
          onPressed: () => {Get.back()},
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: controller.withdrawFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /*
              TextFieldWidget(
                keyboardType: TextInputType.name,
                onSaved: (input) {
                  controller.bank.value = input.toString();
                  return controller.bank.value = input.toString();
                },
                validator: (input) =>
                    input.length < 1 ? "Field is required".tr : null,
                hintText: "Nama Bank".tr,
                labelText: "Bank".tr,
              ),
              */
              DropdownSearchWidget(
                asyncItems: (String filter) async {
                  await controller.getMidtransBanks();
                  return controller.midtransBanks;
                },
                onChanged: (data) {
                  controller.bank.value = data.code.toString();
                },
                hintText: "Bank Name".tr,
                labelText: "Bank".tr,
                validator: (input) {
                  if (input == null)
                    return "Field is required".tr;
                  else
                    return null;
                },
              ),
              TextFieldWidget(
                keyboardType: TextInputType.number,
                onSaved: (input) {
                  controller.rekening.value = double.tryParse(input);
                  return controller.rekening.value = double.tryParse(input);
                },
                validator: (input) =>
                    input.length < 1 ? "Field is required".tr : null,
                hintText: "54628282828".tr,
                labelText: "Nomor Rekening".tr,
              ),
              TextFieldWidget(
                keyboardType: TextInputType.number,
                onSaved: (input) {
                  controller.amount.value = double.tryParse(input);
                  print(controller.amount.value);
                  return controller.amount.value = double.tryParse(input);
                },
                validator: (input) =>
                    input.length < 1 ? "Field is required".tr : null,
                /*initialValue: controller.amount.value.toString(),*/
                hintText: "10000".tr,
                labelText: "Withdraw".tr,
              ),
              Obx(() {
                if (controller.loading.value) {
                  return CircularLoadingWidget(height: 200);
                } else {
                  return BlockButtonWidget(
                    onPressed: () {
                      controller.withdraw();
                    },
                    color: Get.theme.colorScheme.secondary,
                    text: Text(
                      "Withdraw".tr,
                      style: Get.textTheme.titleLarge
                          .merge(TextStyle(color: Get.theme.primaryColor)),
                    ),
                  ).paddingSymmetric(vertical: 10, horizontal: 20);
                }
              })
            ],
          ),
        ),
      ),
    );
  }
}
