import 'dart:convert';

import 'package:at_animal_trader/models/posts.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/widgets/sales/sales_animal.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:at_animal_trader/widgets/sales/list_opst_sales.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<Posts>> fetchPosts() async {
  SharedPreferences localStorage = await SharedPreferences.getInstance();
  final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
  
  final response = await Network().getData("/post?uid=$uid&type=BUSINESS");
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parsePosts, "$data");
}

class OnSalePage extends StatefulWidget {
  @override
  State<OnSalePage> createState() => _OnPageState();
}

class _OnPageState extends State<OnSalePage> {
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
  
  @override
  void initState() {
    super.initState();
    fechtUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
                'Compra y Venta de Animales',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0.4,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          actions: [
            PopupMenuButton(
              icon: Icon(
                  Icons.add_box_outlined,
                  size: 36,
                  color: Color(0xFF000000),
                ),
              itemBuilder: (context){
              return [
                PopupMenuItem<int>(value: 0, child: Text('Compra')),
                PopupMenuItem<int>(value: 1, child: Text('Venta')),
              ];
            }, onSelected:(value){
              if(value == 0){
                Navigator.pushNamed(context, '/buy');
              } else if (value == 1){
                _optBottomSheet(context);
              }
            },)
          ],
        ),
        body: FutureBuilder<List<Posts>>(
          future: fetchPosts(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text('An error has occurred!'));
            } else if (snapshot.hasData) {
              //return SalesAnimal(posts: snapshot.data!);

              List<Posts> posts = snapshot.data!;
              return ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {          
                  return SalesAnimal(
                      posts[index].information.anid,
                    '${posts[index].user.nameUser}',
                    '${posts[index].user.photo}',
                       posts[index].user.uid,
                    '${posts[index].information.biography}',
                    '${posts[index].information.description}',
                    '${posts[index].information.dateCreation}',
                    '${posts[index].information.price}',
                    '${posts[index].information.tel}',
                      posts[index].information.likes,
                      posts[index].information.islike,
                      posts[index].information.gallery,
                      posts[index].information.allComments,
                      posts[index].information.comment,
                      posts[index].information.type,
                      photoProfile,
                      uidProfile
                  );
                });
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ));
  }

  void _optBottomSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext bc) {
          return ListOptsSales();
        });
  }

}
