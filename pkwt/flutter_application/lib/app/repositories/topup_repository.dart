import 'package:get/get.dart';

import '../models/midtrans_model.dart';
import '../providers/firebase_provider.dart';
import '../providers/laravel_provider.dart';

class TopUpRepository {
  LaravelApiClient _laravelApiClient;

  TopUpRepository() {}

  Future<Midtrans> topup(double amount, String id_wallet) {
    _laravelApiClient = Get.find<LaravelApiClient>();
    return _laravelApiClient.topup(amount, id_wallet);
  }
}