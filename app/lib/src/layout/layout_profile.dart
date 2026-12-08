import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:at_animal_trader/src/layout/layout.dart';
import 'package:at_animal_trader/src/pages/home_page.dart';
import 'package:at_animal_trader/src/pages/onsale.dart';
import 'package:at_animal_trader/src/pages/ranching/ranching.dart';
import 'package:at_animal_trader/src/pages/business/classified.dart';
import 'package:at_animal_trader/src/pages/profile/profile_page.dart';

class LayoutPageProfile extends StatefulWidget {
  @override
  State<LayoutPageProfile> createState() => _LayoutPageProfileState();
}

class _LayoutPageProfileState extends State<LayoutPageProfile> {
  int currentTab = 4;
  bool circular = true;
  Map userProfile = new Map();

  void fechtUser() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    var value = localStorage.getString('user') == null ? 0 : 1;
    if (value == 1) {
      if(this.mounted){
        setState(() {
          userProfile = jsonDecode(localStorage.getString('user') ?? '');
          circular = false;
        });
      }
    }
  }

  void initState() {
    super.initState();
    fechtUser();
  }

  final PageStorageBucket bucket = PageStorageBucket();
  Widget currentScreen = ProfilePage();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: PageStorage(
        child: currentScreen,
        bucket: bucket,
      ),
      floatingActionButton: Container(
        width: 70.0,
        height: 70.0,
        padding: EdgeInsets.all(6),
        margin: EdgeInsets.only(top: 100),
        child: FloatingActionButton(
          child: ImageIcon(AssetImage('assets/icons/camera.png'),
              size: 32.0,
              color: currentTab == 2
                  ? Color.fromRGBO(240, 28, 35, 1)
                  : Color.fromRGBO(255, 255, 255, 1)),
          backgroundColor: currentTab == 2
              ? Color.fromRGBO(255, 255, 255, 1)
              : Color.fromRGBO(240, 28, 35, 1),
          onPressed: () {
            setState(() {
              currentScreen = RanchingPage();
              currentTab = 2;
            });
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: ClipPath(
        clipper: OvalTopBorderClipper(),
        child: Container(
          color: Color.fromRGBO(17, 17, 20, 1),
          child: SafeArea(
            top: false,
            bottom: true,
            child: SizedBox(
              height: kBottomNavigationBarHeight + 20,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                color: Color.fromRGBO(17, 17, 20, 1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          currentScreen = HomePage();
                          currentTab = 0;
                        });
                      },
                      onDoubleTap: () {
                        setState(() {
                          Navigator.pushReplacement(
                              context,
                              PageRouteBuilder(
                                  pageBuilder: (a, b, c) => LayoutPage()));
                        });
                      },
                      child: Container(
                        child: Column(
                          children: <Widget>[
                            SizedBox(height: 16.0),
                            Transform.rotate(
                              angle: -0.12,
                              child: Container(
                                width: size.width * 0.1,
                                height: 2.8,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100.0),
                                  color: currentTab == 0
                                      ? Colors.white
                                      : Color.fromRGBO(17, 17, 20, 1),
                                ),
                              ),
                            ),
                            SizedBox(height: 16.0),
                            Icon(
                              Icons.home_rounded,
                              size: 30.0,
                              color:
                                  currentTab == 0 ? Colors.white : Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          currentScreen = OnSalePage();
                          currentTab = 1;
                        });
                      },
                      child: Column(
                        children: <Widget>[
                          SizedBox(height: 10.0),
                          Transform.rotate(
                            angle: -0.07,
                            child: Container(
                              width: size.width * 0.1,
                              height: 2.8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100.0),
                                color: currentTab == 1
                                    ? Colors.white
                                    : Color.fromRGBO(17, 17, 20, 1),
                              ),
                            ),
                          ),
                          SizedBox(height: 22.0),
                          Icon(
                            Icons.attach_money_outlined,
                            size: 30.0,
                            color: currentTab == 1 ? Colors.white : Colors.grey,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: size.width * 0.14),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          currentScreen = ClassifiedPage();
                          currentTab = 3;
                        });
                      },
                      child: Column(
                        children: <Widget>[
                          SizedBox(height: 10.0),
                          Transform.rotate(
                            angle: 0.07,
                            child: Container(
                              width: size.width * 0.1,
                              height: 2.8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100.0),
                                color: currentTab == 3
                                    ? Colors.white
                                    : Color.fromRGBO(17, 17, 20, 1),
                              ),
                            ),
                          ),
                          SizedBox(height: 22.0),
                          Icon(
                            Icons.library_books_outlined,
                            size: 30.0,
                            color: currentTab == 3 ? Colors.white : Colors.grey,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          currentScreen = ProfilePage();
                          currentTab = 4;
                        });
                      },
                      child: circular
                          ? Center()
                          : Column(
                              children: <Widget>[
                                SizedBox(height: 16.0),
                                Transform.rotate(
                                  angle: 0.12,
                                  child: Container(
                                    width: size.width * 0.1,
                                    height: 2.8,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                      color: currentTab == 4
                                          ? Colors.white
                                          : Color.fromRGBO(17, 17, 20, 1),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 16.0),
                                Container(
                                  child: CircleAvatar(
                                    radius: 14.0,
                                    backgroundImage:
                                        NetworkImage(userProfile['photo']),
                                    //AssetImage('assets/profile/profile_1.png'),
                                    backgroundColor: Colors.grey,
                                  ),
                                  decoration: new BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: new Border.all(
                                      color: currentTab == 4
                                          ? Colors.white
                                          : Colors.transparent,
                                      width: 2.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OvalTopBorderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, 0);
    path.lineTo(0, 15);
    path.quadraticBezierTo(size.width / 4, 0, size.width / 2, 0);
    path.quadraticBezierTo(size.width - size.width / 4, 0, size.width, 15);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }
}
