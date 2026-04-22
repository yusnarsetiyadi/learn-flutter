import 'parents/model.dart';

class MidtransBank extends Model {
  String id;
  String code;
  String name;
  DateTime createdAt;

  MidtransBank({this.id, this.code, this.name, this.createdAt});

  MidtransBank.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    code = transStringFromJson(json, 'code');
    name = transStringFromJson(json, 'name');
    createdAt =
      transStringFromJson(json, 'createdAt') == null ? null : DateTime.parse(transStringFromJson(json, 'created_at'));
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name'] = this.name;
    return data;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other &&
          other is MidtransBank &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          code == other.code &&
          name == other.name;

  @override
  int get hashCode =>
      super.hashCode ^ id.hashCode ^ code.hashCode ^ name.hashCode;

  static List<MidtransBank> fromJsonList(List list) {
    if (list == null) return null;
    return list.map((item) => MidtransBank.fromJson(item)).toList();
  }

  ///this method will prevent the override of toString
  String userAsString() {
    return '#${this.id} ${this.name}';
  }

  ///this method will prevent the override of toString
  bool userFilterByCreationDate(String filter) {
    return this.createdAt.toString().contains(filter);
  }

  ///custom comparing function to check if two users are equal
  bool isEqual(MidtransBank model) {
    return this.id == model.id;
  }

  @override
  String toString() => name;
}
