import 'dart:async';
import 'dart:convert';

import 'package:at_animal_trader/arguments/farm.dart';
import 'package:at_animal_trader/models/user.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:at_animal_trader/models/farms.dart';
import 'package:at_animal_trader/services/api.dart';

Future<List<FarmsModel>> fetchFarms() async {
  final response = await Network().getData("/casttle-raising");
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parseFarms, "$data");
}

class RanchingPage extends StatelessWidget {
  const RanchingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: false,
          title: Text(
            'Ganaderías de Registro',
            style: TextStyle(
                fontSize: 26.0,
                fontWeight: FontWeight.bold,
                color: Colors.black),
          ),
          backgroundColor: Colors.white,
          elevation: 0.4,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: ListRanching(),
        /*floatingActionButton: ElevatedButton(
          child: Icon(
            Icons.search_rounded,
            size: 32,
          ),
          style: ElevatedButton.styleFrom(
              primary: Color.fromRGBO(240, 28, 35, 1),
              padding: EdgeInsets.symmetric(vertical: 10),
              shape: CircleBorder()),
          onPressed: () {
            Navigator.pushNamed(context, '/search');
          },
        ),*/
      ),
    );
  }
}

class ListRanching extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: FutureBuilder<List<FarmsModel>>(
          future: fetchFarms(),
          builder: (context, snapshot){
            if (snapshot.hasError) {
              return const Center(child: Text('An error has occurred!'));
            }else if (snapshot.hasData) {
              List<FarmsModel> farm = snapshot.data!;
              
              return ListView.builder(
                  itemCount: farm.length,
                  itemBuilder: (context, index) {
                    return ItemRanch(
                          titleRanch: '${farm[index].name}',
                          pgRanch: '${farm[index].biography}',
                          imgRanch: '${farm[index].photo}',
                          uid : farm[index].uid
                    );
                    /*return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [],
                    );*/
                  }
              );
            }else{
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ),  
    );
  }
}

class ItemRanch extends StatefulWidget {
  final String titleRanch;
  final String pgRanch;
  final String imgRanch;
  final int uid;
  
  ItemRanch({
    Key? key,
    required this.titleRanch,
    required this.pgRanch,
    required this.imgRanch,
    required this.uid,
  }) : super(key: key);

  @override
  ItemRanchState createState() => ItemRanchState(titleRanch:this.titleRanch,pgRanch:this.pgRanch,imgRanch:this.imgRanch,uid:this.uid);
}


class ItemRanchState extends State<ItemRanch> {
  ItemRanchState({
    required this.titleRanch,
    required this.pgRanch,
    required this.imgRanch,
    required this.uid,
  });

  final stTitleRanch = TextStyle(fontSize: 18, fontWeight: FontWeight.bold);
  final stPgRanch = TextStyle(fontSize: 14, color: Colors.grey);
  UserModel userModel = new UserModel(grid: []);
  
  final String titleRanch;
  final String pgRanch;
  final String imgRanch;
  final int uid;

  void fetchUser(uid) async {
    final response = await Network().setData({'id': uid}, '/users/search');
    final body = json.decode(response.body);
    if(this.mounted){
      setState(() {
        userModel = UserModel.fromJson(body['data']);  
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
        isThreeLine: true,
        focusColor: Colors.amber,
        title: Text(this.titleRanch, style: stTitleRanch),
        subtitle: Text(
          this.pgRanch,
          style: stPgRanch,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: NetworkImage(this.imgRanch),
        ),
        trailing: Padding(
          padding: EdgeInsets.symmetric(vertical: 15.0),
          child: FaIcon(
            FontAwesomeIcons.chevronRight,
            size: 20,
          ),
        ),
        onTap: () {
          fetchUser(this.uid); 
          Future.delayed(const Duration(milliseconds: 1000), () {
            if(userModel.name!=null){
              Navigator.pushNamed(context, '/rview',arguments: FarmArguments(this.uid,userModel));  
            }
          });
        },
      );
  }
}
