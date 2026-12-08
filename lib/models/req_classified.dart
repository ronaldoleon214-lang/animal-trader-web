// To parse this JSON data, do
//
//     final reqClassified = reqClassifiedFromJson(jsonString);

import 'package:at_animal_trader/models/classified.dart';

//ReqClassified reqClassifiedFromJson(String str) => ReqClassified.fromJson(json.decode(str));

class ReqClassified {
    ReqClassified({
        required this.message,
        required this.code,
        required this.data,
    });

    String message;
    String code;
    List<Classified> data;

    factory ReqClassified.fromJson(Map<String, dynamic> json) => ReqClassified(
        message: json["message"],
        code: json["code"],
        data: List<Classified>.from(json["data"].map((x) => Classified.fromJson(x))),
    );
}
