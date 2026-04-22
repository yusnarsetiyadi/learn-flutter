import 'package:get/get.dart';

import '../models/midtrans_bank_model.dart';
import '../providers/laravel_provider.dart';

class MidtransBankRepository {
  LaravelApiClient _laravelApiClient;

  MidtransBankRepository() {
    this._laravelApiClient = Get.find<LaravelApiClient>();
  }

  Future<List<MidtransBank>> getAll() {
    return _laravelApiClient.getAllMidtransBanks();
  }
}
