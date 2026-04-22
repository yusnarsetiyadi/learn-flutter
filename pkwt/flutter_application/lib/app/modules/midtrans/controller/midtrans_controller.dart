import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../models/midtrans_model.dart';
import '../../../services/midtrans_service.dart';

class MidtransController extends GetxController {
  WebViewController webView;
  final url = "".obs;
  final progress = 0.0.obs;

  MidtransController() {

  }

  @override
  void onInit() {
    url.value = Get.arguments["redirect_url"];
    super.onInit();
  }
}