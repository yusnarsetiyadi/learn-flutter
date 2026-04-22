import 'dart:convert';

import 'package:connectivity/connectivity.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sync_online_offline_mode/controller.dart';
import 'databasehelper.dart';
import 'infomodel.dart';
import 'package:http/http.dart' as htpp;

// api backend
const _baseUrlBackend = 'http://api.nstack.in/v1/todos';

class SyncronizationData {
  // checking internet connection
  static Future<bool> isInternet() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile) {
      if (await InternetConnectionChecker().hasConnection) {
        print("Mobile data detected & internet connection confirmed.");
        return true;
      } else {
        print('No internet :( Reason:');
        return false;
      }
    } else if (connectivityResult == ConnectivityResult.wifi) {
      if (await InternetConnectionChecker().hasConnection) {
        print("wifi data detected & internet connection confirmed.");
        return true;
      } else {
        print('No internet :( Reason:');
        return false;
      }
    } else {
      print(
          "Neither mobile data or WIFI detected, not internet connection found.");
      return false;
    }
  }

  // sync data from sqflite to mysql, when offline to online mode
  final conn = SqfliteDatabaseHelper.instance;

  Future<List<InfoModel>> fetchAllInfo() async {
    final dbClient = await conn.db;
    List<InfoModel> infoList = [];
    try {
      final maps = await dbClient.query(SqfliteDatabaseHelper.todoTable,
          where: 'is_sync = 0');
      for (var item in maps) {
        infoList.add(InfoModel.fromJson(item));
      }
    } catch (e) {
      print(e.toString());
    }
    return infoList;
  }

  Future saveToMysqlWith(List<InfoModel> infoList) async {
    for (var i = 0; i < infoList.length; i++) {
      Map<String, dynamic> data = {
        "title": infoList[i].name,
        "description": infoList[i].email,
        "is_completed": false,
      };
      final response = await htpp.post(
        Uri.parse(_baseUrlBackend),
        body: jsonEncode(data),
        headers: {'Content-Type': 'application/json'},
      );
      await Controller().updateData(infoList[i].id).then((value) {
        if (value > 0) {
          print("Success");
        } else {
          print("failed");
        }
      });
      if (response.statusCode == 201) {
        print("Data Saved");
        print(response.body.toString());
      } else {
        print(response.statusCode);
      }
    }
  }
}
