import 'infomodel.dart';
import 'databasehelper.dart';

// Create, Read, Update to local storage
class Controller {
  final conn = SqfliteDatabaseHelper.instance;

  Future<int> addData(InfoModel todoModel) async {
    var dbclient = await conn.db;
    int result = 0;
    try {
      result = await dbclient.insert(
          SqfliteDatabaseHelper.todoTable, todoModel.toJson());
    } catch (e) {
      print(e.toString());
    }
    return result;
  }

  Future<int> updateData(int id) async {
    var dbclient = await conn.db;
    int result = 0;
    try {
      result = await dbclient.update(
          SqfliteDatabaseHelper.todoTable, {'is_sync': 1},
          where: 'id=?', whereArgs: [id]);
    } catch (e) {
      print(e.toString());
    }
    return result;
  }

  Future fetchData() async {
    var dbclient = await conn.db;
    List userList = [];
    try {
      List<Map<String, dynamic>> maps = await dbclient
          .query(SqfliteDatabaseHelper.todoTable, orderBy: 'id DESC');
      for (var item in maps) {
        userList.add(item);
      }
    } catch (e) {
      print(e.toString());
    }
    return userList;
  }
}
