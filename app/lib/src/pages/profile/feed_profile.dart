// ignore_for_file: unused_local_variable

import 'dart:convert';

import 'package:at_animal_trader/models/posts.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/widgets/profile/post_animal_feed.dart';
import 'package:at_animal_trader/widgets/profile/sales_animal_feed.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<Posts>> fetchPosts(int gallid) async {
  final response = await Network().getData("/grid/$gallid");
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parsePosts, "$data");
}

class FeedProfile extends StatefulWidget {
  @override
  FeedProfile({required this.gallid});
  final int gallid;

  FeedProfileState createState() => FeedProfileState();
}

class FeedProfileState extends State<FeedProfile> {
  String photoProfile = '';
  int uidProfile = 0;

  void fechtUser() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    var value = localStorage.getString('user') == null ? 0 : 1;
    Map user = jsonDecode(localStorage.getString('user') ?? '');
    if (value == 1) {
      if(this.mounted){
        setState(() {
          photoProfile = user['photo'];
          uidProfile = user['uid'];
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    fechtUser();
  }

  @override
  Widget build(BuildContext context) {
    final constStyle = TextStyle(
        fontSize: 18.0, fontWeight: FontWeight.bold, color: Colors.black);

    final userStyle = TextStyle(
        fontSize: 14.0, fontWeight: FontWeight.w400, color: Colors.grey[600]);

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Column(
          children: [
            //Text('', style: userStyle),
            //SizedBox(height: 2),
            Text('Regresar', style: constStyle),
          ],
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: Colors.grey[50],
        elevation: 0.4,
      ),
      body: Container(
        child: FutureBuilder<List<Posts>>(
          future: fetchPosts(widget.gallid),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text('An error has occurred!'));
            } else if (snapshot.hasData) {
              //return PostAnimalFeed(posts: snapshot.data!);
              List<Posts> posts = snapshot.data!;
              return ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    if (posts[index].information.type == 'POST') {
                      return PostAnimalFeed(
                        posts[index].information.anid,
                        '${posts[index].user.nameUser}',
                        '${posts[index].user.photo}',
                        '${posts[index].information.biography}',
                        '${posts[index].information.description}',
                        '${posts[index].information.dateCreation}',
                        posts[index].information.likes,
                        posts[index].information.islike,
                        posts[index].information.gallery,
                        posts[index].information.allComments,
                        posts[index].information.comment,
                        photoProfile,
                        uidProfile,
                      );
                    } else {
                      return SalesAnimalFeed(
                          posts[index].information.anid,
                          '${posts[index].user.nameUser}',
                          '${posts[index].user.photo}',
                          '${posts[index].information.biography}',
                          '${posts[index].information.description}',
                          '${posts[index].information.dateCreation}',
                          '${posts[index].information.price}',
                          '${posts[index].information.tel}',
                          posts[index].information.likes,
                          posts[index].information.islike,
                          posts[index].information.gallery,
                          posts[index].information.allComments,
                          posts[index].information.type,
                          posts[index].information.comment,
                          photoProfile,
                          uidProfile);
                    }
                  });
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ),
      ),
    );
  }
}
