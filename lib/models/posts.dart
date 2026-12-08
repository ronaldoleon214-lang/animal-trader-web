import 'dart:convert';

List<Posts> parsePosts(String responseBody) {
  final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
  return parsed.map<Posts>((json) => Posts.fromJson(json)).toList();
}

class Posts {
  Posts({
    required this.information,
    required this.user,
  });

  Information information;
  User user;

  factory Posts.fromJson(Map<String, dynamic> json) => Posts(
        information: Information.fromJson(json["information"]),
        user: User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "information": information.toJson(),
        "user": user.toJson(),
      };
}

class Information {
  Information({
    required this.anid,
    /*required this.name,
        required this.race,
        required this.cattleRaising,*/
        required this.biography,
        required this.description,
        required this.type,
        required this.price,
        required this.tel,
        required this.likes,
        required this.islike,
        required this.status,
        required this.dateCreation,
        required this.gallery,
        required this.comment,
        required this.allComments,
    });

    int anid;
    /*String name;
    String race;
    String cattleRaising;*/
    String biography;
    String description;
    String type;
    dynamic price;
    dynamic tel;
    int likes;
    bool islike;
    String status;
    String dateCreation;
    List<Gallery> gallery;
    dynamic comment;
    int allComments;

    factory Information.fromJson(Map<String, dynamic> json) => Information(
        anid: json["anid"],
        /*name: json["name"],
        race: json["race"],
        cattleRaising: json["cattle_raising"],*/
        biography: json["biography"],
        description: json["description"],
        type: json["type"],
        price: json["price"],
        tel: json["tel"],
        likes: json["likes"],
        islike: json["islike"],
        status: json["status"],
        dateCreation: json["date_creation"],
        gallery:
            List<Gallery>.from(json["gallery"].map((x) => Gallery.fromJson(x))),
        comment: json['comment'],
        allComments: json["all_comments"],
      );

  Map<String, dynamic> toJson() => {
        "anid": anid,
        /*"name": name,
        "race": race,
        "cattle_raising": cattleRaising,*/
        "biography": biography,
        "description": description,
        "type": type,
        "price": price,
        "tel": tel,
        "likes": likes,
        "islike": islike,
        "status": status,
        "date_creation": dateCreation,
        "gallery": List<dynamic>.from(gallery.map((x) => x.toJson())),
        "comment": comment,
        "all_comments": allComments,
      };
}

class Gallery {
  Gallery({
    required this.gallid,
    required this.name,
    required this.position,
    required this.type,
    required this.size,
    required this.status,
  });

  int gallid;
  String name;
  int position;
  String type;
  int size;
  String status;

  factory Gallery.fromJson(Map<String, dynamic> json) => Gallery(
        gallid: json["gallid"],
        name: json["name"],
        position: json["position"],
        type: json["type"],
        size: json["size"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "gallid": gallid,
        "name": name,
        "position": position,
        "type": type,
        "size": size,
        "status": status,
      };
}

class Comment {
  Comment({
    required this.comenid,
    required this.user,
    required this.photo,
    required this.commentary
  });

  int comenid;
  String user;
  String photo;
  String commentary;

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        comenid: json["comenid"],
        user: json["user"],
        photo: json["photo"],
        commentary: json["commentary"],
      );

  Map<String, dynamic> toJson() => {
        "comenid": comenid,
        "user": user,
        "photo": photo,
        "commentary": commentary
      };
}

class User {
  User({
    required this.nameUser,
    required this.lastNameUser,
    required this.user,
    required this.photo,
    required this.email,
    required this.uid,
  });

  String? nameUser;
  String? lastNameUser;
  String? user;
  String? photo;
  String? email;
  int uid;

  factory User.fromJson(Map<String, dynamic> json) => User(
        nameUser: json["name_user"],
        lastNameUser: json["last_name_user"],
        user: json["user"],
        photo: json["photo"],
        email: json["email"],
        uid: json["uid"],
      );

  Map<String, dynamic> toJson() => {
        "name_user": nameUser,
        "last_name_user": lastNameUser,
        "user": user,
        "photo": photo,
        "email": email,
        "uid": uid,
      };
}
