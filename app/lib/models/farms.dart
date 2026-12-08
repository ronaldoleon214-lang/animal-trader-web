// To parse this JSON data, do
//
//     final farmsModel = farmsModelFromJson(jsonString);

import 'dart:convert';

FarmsModel farmsModelFromJson(String str) => FarmsModel.fromJson(json.decode(str));

String farmsModelToJson(FarmsModel data) => json.encode(data.toJson());

List<FarmsModel> parseFarms(String responseBody) {
  final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
  return parsed.map<FarmsModel>((json) => FarmsModel.fromJson(json)).toList();
}

class FarmsModel {
    FarmsModel({
      required this.uid,
      required this.name,
      this.lastName,
      required this.photo,
      this.biography,
    });

    int uid;
    String name;
    dynamic lastName;
    String photo;
    String? biography;

    factory FarmsModel.fromJson(Map<String, dynamic> json) => FarmsModel(
        uid: json["uid"],
        name: json["name"],
        lastName: json["last_name"],
        photo: json["photo"],
        biography: json["biography"],
    );

    Map<String, dynamic> toJson() => {
        "uid": uid,
        "name": name,
        "last_name": lastName,
        "photo": photo,
        "biography": biography,
    };
}
