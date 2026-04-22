class InfoModel {
  // model database for sqflite and mysql
  InfoModel({
    required this.id,
    required this.name,
    required this.email,
    required this.gender,
    required this.isSync,
  });

  int id;
  String name;
  String email;
  String gender;
  int isSync;

  // convert data from json to object
  factory InfoModel.fromJson(Map<String, dynamic> json) => InfoModel(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        gender: json["gender"],
        isSync: json["is_sync"],
      );

  // convert data from object to json
  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "gender": gender,
        "is_sync": isSync,
      };
}
