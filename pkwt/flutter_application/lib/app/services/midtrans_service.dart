import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../models/midtrans_model.dart';

class MidtransService extends GetxService {
  final midtrans = Midtrans().obs;
  GetStorage _box;

  MidtransService() {
    _box = new GetStorage();
  }

  Future<MidtransService> init() async {
    midtrans.listen((Midtrans midtrans) {
      _box.write("midtrans", midtrans.toJson());
    });

    return this;
  }

  Future getMidtrans() async {
    if (_box.hasData("midtrans")) {
      midtrans.value = Midtrans.fromJson(await _box.read("midtrans"));
    }
  }

  Future removeMidtrans() async {
    midtrans.value = new Midtrans();
    await _box.remove("midtrans");
  }
}