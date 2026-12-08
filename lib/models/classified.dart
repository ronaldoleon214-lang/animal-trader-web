import 'dart:convert';

List<Classified> parseClassified(String responseBody){
    final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
    return parsed.map<Classified>((json) => Classified.fromJson(json)).toList();
}

class Classified {
    Classified({
        required this.clasid,
        required this.name,
        required this.permalink,
        required this.image,
        required this.status,
        required this.dateCreation,
        required this.uid,
    });

    int clasid;
    String name;
    String permalink;
    String image;
    String status;
    String dateCreation;
    int uid;

    factory Classified.fromJson(Map<String, dynamic> json) => Classified(
        clasid: json["clasid"],
        name: json["name"],
        permalink: json["permalink"],
        image: json["image"],
        status: json["status"],
        dateCreation: json["date_creation"],
        uid: json["uid"],
    );
}
