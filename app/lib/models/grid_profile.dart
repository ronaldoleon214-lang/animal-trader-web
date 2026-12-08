import 'dart:convert';

GridProfile gridProfileFromJson(String str) =>
    GridProfile.fromJson(json.decode(str));

String gridProfileToJson(GridProfile data) => json.encode(data.toJson());

List<GridProfile> parseGridProfile(String responseBody) {
  final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
  return parsed.map<GridProfile>((json) => GridProfile.fromJson(json)).toList();
}

class GridProfile {
  GridProfile({
    required this.gallid,
    required this.image,
    required this.type,
    required this.file,
  });

  int gallid;
  String image;
  String type;
  String file;

  factory GridProfile.fromJson(Map<String, dynamic> json) => GridProfile(
        gallid: json["gallid"],
        image: json["image"],
        type: json["type"],
        file: json["file"],
      );

  Map<String, dynamic> toJson() => {
        "gallid": gallid,
        "image": image,
        "type": type,
        "file": file,
      };
}
