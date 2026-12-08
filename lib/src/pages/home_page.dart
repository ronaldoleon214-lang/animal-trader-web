// ignore_for_file: unnecessary_statements

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/models/posts.dart';
import 'package:at_animal_trader/src/layout/layout.dart';
import 'package:at_animal_trader/widgets/advertising.dart';
import 'package:at_animal_trader/widgets/post/post_animal.dart';
import 'package:at_animal_trader/widgets/post/list_opts_public.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<Posts>> fetchPosts() async {
  SharedPreferences localStorage = await SharedPreferences.getInstance();
  final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];

  final response = await Network().getData("/post?uid=$uid&type=POST");
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parsePosts, "$data");
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var imageModal = "";
  final List<Posts> posts = [];
  String photoProfile = '';
  int uidProfile = 0;

  //getDataUser - Photo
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

  //getImageModal
  Future<void> getImageModal() async {
    final response = await Network().getData('/modal?quantity=1');
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      if(this.mounted){
        setState(() {
          imageModal = body['data'][0]['image'];
        });
      }
    } else {
      if(this.mounted){
        setState(() {
          imageModal = "";
        });
      }
    }
  }

  @override
  void initState() {
    if(mounted) {
      super.initState();
    }
    getImageModal();
    fechtUser();
    startTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            GestureDetector(
              onTap: (){
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              },
              child:Image.asset('assets/logos/at_sm_logo.png', width: 100.0)
            ),
            IconButton(
              icon: Icon(
                Icons.add_box_outlined,
                size: 36,
              ),
              alignment: Alignment.centerRight,
              color: Colors.black,
              splashRadius: 1,
              padding: EdgeInsets.all(0.0),
              onPressed: () {
                _optBottomSheet(context);
              },
            ),
          ],
        ),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0.4,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: RefreshIndicator(
        onRefresh: () {
          Navigator.pushReplacement(context,
              PageRouteBuilder(pageBuilder: (a, b, c) => LayoutPage()));
          return Future.value(false);
        },
        child: FutureBuilder<List<Posts>>(
          future: fetchPosts(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text('An error has occurred!'));
            } else if (snapshot.hasData) {
              //return PostAnimal(posts: snapshot.data!);
              List<Posts> posts = snapshot.data!;
              return ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    return PostAnimal(
                      posts[index].information.anid,
                      '${posts[index].user.nameUser}',
                      '${posts[index].user.photo}',
                      posts[index].user.uid,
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

  void _optBottomSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext bc) {
          return ListOptsPublic();
        });
  }

  startTime() {
    Future.delayed(Duration(seconds: 3), () async {
      bool endMod = false;
      if(imageModal != ""){
        Timer.run(() {
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Advertising(image: imageModal),
                  ElevatedButton(
                    child: Icon(Icons.close),
                    style: ButtonStyle(
                      elevation: MaterialStateProperty.all(0),
                      shape: MaterialStateProperty.all(CircleBorder()),
                      backgroundColor: MaterialStateProperty.all(
                          Colors.redAccent), // <-- Button color
                      overlayColor:
                          MaterialStateProperty.resolveWith<Color?>((states) {
                        if (states.contains(MaterialState.pressed))
                          return Colors.red[600]; // <-- Splash color
                      }),
                    ),
                    onPressed: () {
                      Navigator.of(context).maybePop();
                      setState(() {
                        endMod = true;
                      });
                    },
                  ),
                ],
              );
            });
        });
        await Future.delayed(Duration(seconds: 5)); 
        (endMod != true) ? Navigator.of(context).maybePop() : '';
      }
    });
  }
}
