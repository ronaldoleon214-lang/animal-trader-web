import 'dart:convert';

// attribute description as facebook

List<Business> parseBusiness(String responseBody){
    final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
    return parsed.map<Business>((json) => Business.fromJson(json)).toList();
}

class Business {
    Business({
        required  this.busid,
        required  this.name,
        required  this.permalink,
        required  this.sumary,
        required  this.facebook,
                  this.price,
        required this.status,
        required this.photo,
                  this.video,
                  this.vigency,
                  this.address,
                  this.state,
                  this.lat,
                  this.long,
         required this.tel,
         required this.email,
                  this.image,
                  this.url,
        required  this.clasid,
        required  this.uid,
        required  this.ubid,
    });

    int busid;
    String name;
    String permalink;
    String sumary;
    String facebook;
    String ?price;
    String status;
    String photo;
    dynamic video;
    String ?vigency;
    String ?address;
    String ?state;
    dynamic lat;
    dynamic long;
    String tel;
    String email;
    dynamic image;
    dynamic url;
    int clasid;
    int uid;
    int ubid;

    factory Business.fromJson(Map<String, dynamic> json) => Business(
        busid: json["busid"],
        name: json["name"],
        permalink: json["permalink"],
        sumary: json["sumary"],
        facebook: json["facebook"],
        price: json["price"],
        status: json["status"],
        photo: json["photo"],
        video: json["video"],
        vigency: json["vigency"],
        address: json["Address"],
        state: json["state"],
        lat: json["lat"],
        long: json["long"],
        tel: json["tel"],
        email: json["email"],
        image: json["image"],
        url: json["url"],
        clasid: json["clasid"],
        uid: json["uid"],
        ubid: json["ubid"],
    );

    Map<String, dynamic> toJson() => {
        "busid": busid,
        "name": name,
        "permalink": permalink,
        "sumary": sumary,
        "facebook": facebook,
        "price": price,
        "status": status,
        "photo": photo,
        "video": video,
        "vigency": vigency,
        "Address": address,
        "state": state,
        "lat": lat,
        "long": long,
        "tel": tel,
        "email": email,
        "image": image,
        "url": url,
        "clasid": clasid,
        "uid": uid,
        "ubid": ubid,
    };
}
