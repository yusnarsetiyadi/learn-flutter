import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../../../../common/helper.dart';
import '../../global_widgets/block_button_widget.dart';
import '../../global_widgets/circular_loading_widget.dart';
import '../../global_widgets/text_field_widget.dart';
import '../controller/deposit_controller.dart';

class DepositView extends GetView<DepositController> {
  @override
  Widget build(BuildContext context) {
    controller.topupFormKey = new GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Top Up".tr,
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
      body: Form(
        key: controller.topupFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
              labelText: "Top Up".tr,
            ),
            Obx(() {
              if (controller.loading.value) {
                return CircularLoadingWidget(height: 200);
              } else {
                return BlockButtonWidget(
                  onPressed: () {
                    controller.topup();
                  },
                  color: Get.theme.colorScheme.secondary,
                  text: Text(
                    "Top Up".tr,
                    style: Get.textTheme.titleLarge
                        .merge(TextStyle(color: Get.theme.primaryColor)),
                  ),
                ).paddingSymmetric(vertical: 10, horizontal: 20);
              }
            }),
          ],
        ),
      ),
    );
  }
}
