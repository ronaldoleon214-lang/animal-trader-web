import 'dart:convert';

import 'package:at_animal_trader/models/user.dart';
import 'package:at_animal_trader/widgets/users/shared_list_users.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'package:at_animal_trader/arguments/farm.dart';
import 'package:at_animal_trader/models/grid_profile.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/src/pages/profile/feed_profile.dart';

Future<List<GridProfile>> fetchGrid(uid) async {
  final response = await Network().getData('/grid?uid=$uid');
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parseGridProfile, "$data");
}

class RanchingView extends StatefulWidget {
  @override
  RanchingviewState createState() => RanchingviewState();
}

class RanchingviewState extends State<RanchingView> {
  bool circular = true;
  int uid = 0;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as FarmArguments;
    UserModel userModel = args.userModel;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            HeaderProfile(userModel: userModel),
            //FollowProfile(),
            SizedBox(height: 20),
            Divider(height: 0, thickness: 1, color: Colors.grey[300]),
            FutureBuilder<List<GridProfile>>(
              future: fetchGrid(args.uid),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('An error has occurred!'));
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
            SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}

class HeaderProfile extends StatelessWidget {
  const HeaderProfile({Key? key, required this.userModel}) : super(key: key);

  final UserModel userModel;

  void _sharedBottomSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext bc) {
          return SharedListUsers();
        });
  }

  @override
  Widget build(BuildContext context) {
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
        image: NetworkImage('${userModel.background}'),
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
        top: 49.0,
        left: 15.0,
        child: TextButton.icon(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_back,
            size: 24.0,
            color: Colors.white,
          ),
          label: Text('Regresar'),
          style: createBtn,
        ),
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
                  _sharedBottomSheet(context);
                },
                child: Padding(
                  padding: EdgeInsets.all(6.0),
                  child: Icon(
                    Icons.more_vert,
                    size: 24.0,
                    color: Colors.white,
                  ),
                ),
              ),
            )),
      ),
      Container(
        margin: EdgeInsets.only(top: 45.0, bottom: 10.0),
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
                      Text('${userModel.name}', style: _stName, maxLines: 3),
                      SizedBox(height: 5.0),
                      Text('${userModel.rol}', style: _stTag),
                      SizedBox(height: 5.0),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined,
                              size: 14, color: Colors.lightBlue[800]),
                          SizedBox(
                            width: size.width * 0.40,
                            child: Text(
                              'Monte Largo 1ra. sección, Macuspana, Tabasco',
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
                    backgroundImage: NetworkImage('${userModel.photo}'),
                    backgroundColor: Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.0),
            Text(
              '${userModel.biography}',
              style: TextStyle(fontSize: 15.0),
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    ]);
  }
}

class FollowProfile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.lightBlueAccent[700],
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
        child: Text('Seguir ganadería',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5)),
        style: raisedButtonStyle,
        onPressed: () {},
      ),
    );
  }
}

// class FamousCow extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           margin: EdgeInsets.only(bottom: 15.0),
//           padding: EdgeInsets.symmetric(horizontal: 15.0),
//           child: Text(
//             'Razas en pertenencia',
//             style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
//           ),
//         ),
//         SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//               SizedBox(width: 15),
//               Container(
//                 width: 65,
//                 margin: EdgeInsets.only(right: 20.0),
//                 child: Column(
//                   children: <Widget>[
//                     CircleAvatar(
//                       radius: 32.0,
//                       backgroundImage: AssetImage('assets/famous/famous_1.png'),
//                       backgroundColor: Colors.grey,
//                     ),
//                     SizedBox(height: 5.0),
//                     Text(
//                       'Beefmaster',
//                       textAlign: TextAlign.center,
//                       softWrap: true,
//                       overflow: TextOverflow.ellipsis,
//                     )
//                   ],
//                 ),
//               ),
//               Container(
//                 width: 65,
//                 margin: EdgeInsets.only(right: 20.0),
//                 child: Column(
//                   children: <Widget>[
//                     CircleAvatar(
//                       radius: 32.0,
//                       backgroundImage: AssetImage('assets/famous/famous_2.png'),
//                       backgroundColor: Colors.grey,
//                     ),
//                     SizedBox(height: 5.0),
//                     Text(
//                       'Brune',
//                       textAlign: TextAlign.center,
//                       softWrap: true,
//                       overflow: TextOverflow.ellipsis,
//                     )
//                   ],
//                 ),
//               ),
//               Container(
//                 width: 65,
//                 margin: EdgeInsets.only(right: 20.0),
//                 child: Column(
//                   children: <Widget>[
//                     CircleAvatar(
//                       radius: 32.0,
//                       backgroundImage: AssetImage('assets/famous/famous_3.png'),
//                       backgroundColor: Colors.grey,
//                     ),
//                     SizedBox(height: 5.0),
//                     Text(
//                       'Parthenaise',
//                       textAlign: TextAlign.center,
//                       softWrap: true,
//                       overflow: TextOverflow.ellipsis,
//                     )
//                   ],
//                 ),
//               ),
//               Container(
//                 width: 65,
//                 margin: EdgeInsets.only(right: 20.0),
//                 child: Column(
//                   children: <Widget>[
//                     CircleAvatar(
//                       radius: 32.0,
//                       backgroundImage: AssetImage('assets/famous/famous_4.png'),
//                       backgroundColor: Colors.grey,
//                     ),
//                     SizedBox(height: 5.0),
//                     Text(
//                       'Shorthorn lechero',
//                       textAlign: TextAlign.center,
//                       softWrap: true,
//                       overflow: TextOverflow.ellipsis,
//                     )
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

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
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image(
                image: NetworkImage('${grid[index].image}'),
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;

                  return Container(
                    width: size.width,
                    height: size.height,
                    color: Colors.grey[350],
                  );
                },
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
              ): Container(),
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
