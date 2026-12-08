// ignore_for_file: unused_import
import 'dart:convert';

import 'package:at_animal_trader/arguments/farm.dart';
//import 'package:at_animal_trader/src/pages/maps.dart';
import 'package:at_animal_trader/src/pages/profile/setting.dart';
import 'package:at_animal_trader/src/pages/ranching/ranching_profile.dart';
import 'package:at_animal_trader/widgets/sales/list_opst_sales.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:at_animal_trader/models/user.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/models/grid_profile.dart';
import 'package:at_animal_trader/widgets/profile/edit_profile.dart';
import 'package:at_animal_trader/widgets/post/list_opts_public.dart';
import 'package:at_animal_trader/src/pages/profile/feed_profile.dart';
import 'package:video_player/video_player.dart';

Future<List<GridProfile>> fetchGrid() async {
  SharedPreferences localStorage = await SharedPreferences.getInstance();
  final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
  final response = await Network().getData('/grid?uid=$uid');
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parseGridProfile, "$data");
}

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UserModel userModel = new UserModel(grid: []);
  bool circular = true;

  @override
  void initState() {
    super.initState();
    fetchUser();
  }

  void fetchUser() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
    final response = await Network().setData({'id': uid}, '/users/search');
    if(this.mounted){
      setState(() {
        final body = json.decode(response.body);
        userModel = UserModel.fromJson(body['data']);
        circular = false;
      });
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: circular
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  headeInfo(userModel),
                  SizedBox(height: 10),
                  _editProfile(context),
                  SizedBox(height: 20),
                  Divider(height: 0, thickness: 1, color: Colors.grey[300]),
                  FutureBuilder<List<GridProfile>>(
                    future: fetchGrid(),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return const Center(
                            child: Text('An error has occurred!'));
                      } else if (snapshot.hasData) {
                        return GridViewProfile(grid: snapshot.data!);
                      } else {
                        return Padding(
                          padding: const EdgeInsets.only(top: 60.0),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 120),
                ],
              ),
            ),
    );
  }

  Widget headeInfo(UserModel userModel) {
    final typeUser = userModel.rol == 'GANADERIA' ? 'Ganaderia' : 'Ganadero';

    final _stName = TextStyle(
        fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.black);
    final _stTag = TextStyle(fontSize: 16.0, color: Colors.grey);
    final _stLoc = TextStyle(fontSize: 14.0, color: Colors.lightBlue[800]);

    final size = MediaQuery.of(context).size;

    final ButtonStyle createBtn = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.black45,
      minimumSize: Size(0, 36),
      padding: EdgeInsets.only(left: 10.0, right: 15.0),
      shape: StadiumBorder(),
    );

    return Stack(children: <Widget>[
      Image(
        width: size.width,
        height: 200.0,
        image: NetworkImage(userModel.background),
        colorBlendMode: BlendMode.multiply,
        color: Colors.black12,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          return Container(
            width: size.width,
            height: 200.0,
            color: Colors.grey[350],
          );
        },
      ),
      Positioned(
        top: 55.0,
        right: 15.0,
        child: Material(
            type: MaterialType
                .transparency, //Makes it usable on any background color, thanks @IanSmith
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.black45,
                shape: BoxShape.circle,
              ),
              child: InkWell(
                //This keeps the splash effect within the circle
                borderRadius: BorderRadius.circular(
                    1000.0), //Something large to ensure a circle
                onTap: () {
                  Navigator.pushNamed(context, '/setting',
                      arguments: FarmArguments(userModel.uid!, userModel));
                },
                child: Padding(
                  padding: EdgeInsets.all(6.0),
                  child: Icon(
                    Icons.settings_outlined,
                    size: 24.0,
                    color: Colors.white,
                  ),
                ),
              ),
            )),
      ),
      Positioned(
        top: 49.0,
        left: 15.0,
        child: TextButton.icon(
          onPressed: () {
            _optBottomSheet(context);
          },
          icon: Icon(
            Icons.add,
            size: 26.0,
            color: Colors.white,
          ),
          label: Text('Publicar'),
          style: createBtn,
        ),
      ),
      Container(
        margin: EdgeInsets.only(top: 45.0),
        padding:
            EdgeInsets.only(top: 96.0, left: 15.0, bottom: 0.0, right: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                SizedBox(
                  width: size.width * 0.5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(height: 70.0),
                      Text(userModel.name, style: _stName, maxLines: 3),
                      SizedBox(height: 5.0),
                      Text(typeUser, style: _stTag),
                      SizedBox(height: 5.0),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined,
                              size: 14, color: Colors.lightBlue[800]),
                          SizedBox(
                            width: size.width * 0.40,
                            child: Text(
                              userModel.direction,
                              style: _stLoc,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              softWrap: false,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.0),
                    color: Colors.white,
                  ),
                  padding: EdgeInsets.all(3.0),
                  child: CircleAvatar(
                    radius: 68.0,
                    backgroundImage: NetworkImage(userModel.photo),
                    backgroundColor: Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.0),
            Text(
              userModel.biography == null ? '' : userModel.biography,
              style: TextStyle(fontSize: 15.0),
            ),
          ],
        ),
      ),
    ]);
  }

  // Widget _viewBaul(BuildContext context) {
  //   bool _switchValue = true;
  //   return Container(
  //     margin: EdgeInsets.only(top: 5.0),
  //     child: Row(
  //       children: <Widget>[
  //         Transform.scale(
  //           scale: 0.70,
  //           child: CupertinoSwitch(
  //             activeColor: Colors.grey[800],
  //             value: _switchValue,
  //             onChanged: (bool value) {
  //               setState(() {
  //                 _switchValue = value;
  //               });
  //             },
  //           ),
  //         ),
  //         Text(
  //           'Mostrar baúl al publico',
  //           style: TextStyle(
  //               fontSize: 15.0,
  //               color: Colors.black,
  //               fontWeight: FontWeight.bold),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _editProfile(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.black,
      backgroundColor: Colors.grey[300],
      minimumSize: Size(size.width, 36),
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6.0),
        side: BorderSide(color: Colors.grey, width: 1),
      ),
      elevation: 0,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: OutlinedButton(
        child: Text('Editar perfil',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.bold)),
        style: raisedButtonStyle,
        onPressed: () {
          _optEditProfile(context);
        },
      ),
    );
  }

  void _optEditProfile(BuildContext context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useRootNavigator: true,
        backgroundColor: Colors.transparent,
        builder: (BuildContext bc) {
          return EditProfilePage(userModel: userModel);
        });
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

class GridViewProfile extends StatelessWidget {
  const GridViewProfile({Key? key, required this.grid}) : super(key: key);
  final List<GridProfile> grid;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GridView.builder(
      shrinkWrap: true,
      itemCount: grid.length,
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 1.0,
        crossAxisSpacing: 1.0,
      ),
      itemBuilder: (context, index) {
        return GestureDetector(
          // WIDGET DE IMAGEN CON ICON $
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: '${grid[index].image}',
                fit : BoxFit.cover,
                progressIndicatorBuilder: (context, url, downloadProgress) => 
                  CircularProgressIndicator(value: downloadProgress.progress),
                  errorWidget: (context, url, error) => Icon(Icons.error),
              ),
              grid[index].type=="VENTA" ? Positioned(
                top: 10,
                right: 10,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: 0.5,
                      top: 0.5,
                      child: Icon(Icons.monetization_on,
                          color: Colors.black54.withOpacity(0.4), size: 25),
                    ),
                    Icon(Icons.monetization_on, color: Color.fromRGBO(240, 28, 35, 1)),
                  ],
                ),
              ): grid[index].type=="COMPRA" ? Positioned(
                top: 10,
                right: 10,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: 0.5,
                      top: 0.5,
                      child: Icon(Icons.monetization_on,
                          color: Colors.black54.withOpacity(0.4), size: 25),
                    ),
                    Icon(Icons.monetization_on, color: Colors.lightBlue[700]),
                  ],
                ),
              ):Container(),
            ],
          ),
          onTap: () {
            Navigator.push(
                context,
                PageRouteBuilder(
                  barrierColor: Colors.black87,
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      FeedProfile(gallid: grid[index].gallid),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                    return ScaleTransition(
                      alignment: Alignment.center,
                      filterQuality: FilterQuality.high,
                      scale: CurvedAnimation(
                        parent: animation,
                        curve: Interval(
                          0.00,
                          0.50,
                          curve: Curves.easeInOut,
                        ),
                      ),
                      child: child,
                    );
                  },
                  transitionDuration: Duration(milliseconds: 600),
                  reverseTransitionDuration: Duration(milliseconds: 500),
                ));
          },
        );
      },
      physics: new NeverScrollableScrollPhysics(),
    );
  }
}

// WIDGET DE IMAGEN SIN ICON $
// Image(
//   image: NetworkImage('${grid[index].image}'),
//   fit: BoxFit.cover,
//   loadingBuilder: (context, child, loadingProgress) {
//     if (loadingProgress == null) return child;
//     return Container(
//       width: size.width,
//       height: size.height,
//       color: Colors.grey[350],
//     );
//   },
// ),

//REDIRECCION AL MAPA (despues de click en la ubicación)
// GestureDetector(
//   onTap: () {
//     Navigator.push(
//         context,
//         PageRouteBuilder(
//           pageBuilder: (context, animation,
//                   secondaryAnimation) =>
//               MapsPage(),
//           transitionsBuilder: (context, animation,
//               secondaryAnimation, child) {
//             const begin = Offset(0.0, 1.0);
//             const end = Offset.zero;
//             const curve = Curves.ease;
//             var tween = Tween(
//                     begin: begin, end: end)
//                 .chain(CurveTween(curve: curve));
//             return SlideTransition(
//               position: animation.drive(tween),
//               child: child,
//             );
//           },
//         ));
//   },
//   child: Text(
//     'Monte Largo 1ra. sección, Macuspana, Tabasco',
//     style: _stLoc,
//     overflow: TextOverflow.ellipsis,
//     maxLines: 1,
//     softWrap: false,
//   ),
// ),
