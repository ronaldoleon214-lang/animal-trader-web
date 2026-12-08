import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

List<UserModel> parseUser(String responseBody) {
  final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
  return parsed.map<UserModel>((json) => UserModel.fromJson(json)).toList();
}

class UserModel {
  UserModel({
    this.uid,
    this.name,
    this.lastName,
    this.rememberToken,
    this.user,
    this.email,
    this.password,
    this.phone,
    this.rol,
    this.status,
    this.photo,
    this.background,
    this.dateCreation,
    this.otid,
    this.rfc,
    this.direction,
    this.cp,
    this.colony,
    this.birth,
    this.biography,
    this.sex,
    this.tiktok,
    this.facebook,
    this.website,
    this.extraPhone,
    this.extraEmail,
    this.towid,
    this.town,
    this.staid,
    this.state,
    required this.grid,
  });

  int? uid;
  dynamic name;
  dynamic lastName;
  dynamic rememberToken;
  dynamic user;
  dynamic email;
  dynamic password;
  dynamic phone;
  dynamic rol;
  dynamic status;
  dynamic photo;
  dynamic background;
  dynamic dateCreation;
  int? otid;
  dynamic rfc;
  dynamic direction;
  dynamic cp;
  dynamic colony;
  dynamic birth;
  dynamic biography;
  dynamic sex;
  dynamic tiktok;
  dynamic facebook;
  dynamic website;
  dynamic extraPhone;
  dynamic extraEmail;
  int? towid;
  dynamic town;
  int? staid;
  dynamic state;
  List<Grid> grid;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        uid: json["uid"],
        name: json["name"],
        lastName: json["last_name"],
        rememberToken: json["remember_token"],
        user: json["user"],
        email: json["email"],
        password: json["password"],
        phone: json["phone"],
        rol: json["rol"],
        status: json["status"],
        photo: json["photo"],
        background: json["background"],
        dateCreation: DateTime.parse(json["date_creation"]),
        otid: json["otid"],
        rfc: json["rfc"],
        direction: json["direction"],
        cp: json["cp"],
        colony: json["colony"],
        birth: json["birth"],
        biography: json["biography"],
        sex: json["sex"],
        tiktok: json["tiktok"],
        facebook: json["facebook"],
        website: json["website"],
        extraPhone: json["extra_phone"],
        extraEmail: json["extra_email"],
        towid: json["towid"],
        town: json["town"],
        staid: json["staid"],
        state: json["state"],
        grid: List<Grid>.from(json["grid"].map((x) => Grid.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "uid": uid,
        "name": name,
        "last_name": lastName,
        "remember_token": rememberToken,
        "user": user,
        "email": email,
        "password": password,
        "phone": phone,
        "rol": rol,
        "status": status,
        "photo": photo,
        "background": background,
        "date_creation": dateCreation.toIso8601String(),
        "otid": otid,
        "rfc": rfc,
        "direction": direction,
        "cp": cp,
        "colony": colony,
        "birth": birth,
        "biography": biography,
        "sex": sex,
        "tiktok": tiktok,
        "facebook": facebook,
        "website": website,
        "extra_phone": extraPhone,
        "extra_email": extraEmail,
        "towid": towid,
        "town": town,
        "staid": staid,
        "state": state,
        "grid": List<dynamic>.from(grid.map((x) => x.toJson())),
      };
}

class Grid {
  Grid({
    this.gallid,
    this.image,
  });

  dynamic gallid;
  dynamic image;

  factory Grid.fromJson(Map<String, dynamic> json) => Grid(
        gallid: json["gallid"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "gallid": gallid,
        "image": image,
      };
}
