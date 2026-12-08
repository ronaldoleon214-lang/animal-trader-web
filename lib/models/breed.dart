// To parse this JSON data, do
//
//     final breedModel = breedModelFromJson(jsonString);

import 'dart:convert';

BreedModel breedModelFromJson(String str) => BreedModel.fromJson(json.decode(str));

String breedModelToJson(BreedModel data) => json.encode(data.toJson());

List<BreedModel> parseBreed(String responseBody){
  final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
  return parsed.map<BreedModel>((json) => BreedModel.fromJson(json)).toList();
}

class BreedModel {
    BreedModel({
        required this.breid,
        this.breed1,
        this.breed2,
        this.breed3,
        this.breed4,
        this.breed5,
        required this.uid,
    });

    int breid;
    String? breed1;
    String? breed2;
    String? breed3;
    String? breed4;
    String? breed5;
    int uid;

    factory BreedModel.fromJson(Map<String, dynamic> json) => BreedModel(
        breid: json["breid"],
        breed1: json["breed_1"],
        breed2: json["breed_2"],
        breed3: json["breed_3"],
        breed4: json["breed_4"],
        breed5: json["breed_5"],
        uid: json["uid"],
    );

    Map<String, dynamic> toJson() => {
        "breid": breid,
        "breed_1": breed1,
        "breed_2": breed2,
        "breed_3": breed3,
        "breed_4": breed4,
        "breed_5": breed5,
        "uid": uid,
    };
}
