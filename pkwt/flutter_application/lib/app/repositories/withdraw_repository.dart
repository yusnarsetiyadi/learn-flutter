import 'package:get/get.dart';

import '../providers/laravel_provider.dart';

class WithdrawRepository {
  LaravelApiClient _laravelApiClient;

  WithdrawRepository() {}

  Future<bool> withdraw(double amount, String id_wallet,int rekening,String bank) {
    _laravelApiClient = Get.find<LaravelApiClient>();
    return _laravelApiClient.withdraw(amount, id_wallet,rekening,bank);
  }

}