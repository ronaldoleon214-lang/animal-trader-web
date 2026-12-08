// To parse this JSON data, do
//
//     final commentaryModel = commentaryModelFromJson(jsonString);

import 'dart:convert';

CommentaryModel commentaryModelFromJson(String str) => CommentaryModel.fromJson(json.decode(str));

String commentaryModelToJson(CommentaryModel data) => json.encode(data.toJson());

List<CommentaryModel> parseComentary(String responseBody) {
  final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
  return parsed.map<CommentaryModel>((json) => CommentaryModel.fromJson(json)).toList();
}

class CommentaryModel {
    CommentaryModel({
        required this.uid,
        required this.user,
        required this.photo,
        required this.comenid,
        required this.commentary,
        required this.dateCreation,
    });

    int uid;
    dynamic user;
    String photo;
    int comenid;
    String commentary;
    String dateCreation;

    factory CommentaryModel.fromJson(Map<String, dynamic> json) => CommentaryModel(
        uid: json["uid"],
        user: json["user"],
        photo: json["photo"],
        comenid: json["comenid"],
        commentary: json["commentary"],
        dateCreation: json["date_creation"],
    );

    Map<String, dynamic> toJson() => {
        "uid": uid,
        "user": user,
        "photo": photo,
        "comenid": comenid,
        "commentary": commentary,
        "date_creation": dateCreation,
    };
}
