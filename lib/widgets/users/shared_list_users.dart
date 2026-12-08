// ignore_for_file: unused_import, unused_local_variable

import 'dart:convert';
import 'dart:io';

import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/src/layout/layout_profile.dart';
import 'package:at_animal_trader/src/pages/profile/profile_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:share_plus/share_plus.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedListUsers extends StatelessWidget {
  const SharedListUsers({Key? key}) : super(key: key);
// const SharedListUsers(
//       {Key? key, required this.anid, String? description, String? nameUser})
//       : super(key: key);
  // final int anid;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.black54,
      backgroundColor: Colors.grey[100],
      minimumSize: Size(size.width, 60),
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 0,
    );

    return Container(
      padding: EdgeInsets.only(left: 15.0, bottom: 30.0, right: 15.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: SafeArea(
        child: Wrap(alignment: WrapAlignment.center, children: <Widget>[
          _buildHandle(context),
          SizedBox(height: 15.0),
          Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[100],
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      width: size.width * .44,
                      child: Column(
                        children: [
                          FaIcon(FontAwesomeIcons.arrowUpFromBracket,
                              size: 20, color: Colors.blue[700]),
                          SizedBox(height: 10),
                          Text(
                            'Compartir',
                            style: TextStyle(color: Colors.blue[700]),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);

                      if (Platform.isIOS)
                        _onShareIOS(context);
                      else
                        _onShare(context);
                    },
                  ),
                  GestureDetector(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[100],
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      width: size.width * .44,
                      child: Column(
                        children: [
                          Icon(
                            Icons.delete_outline_outlined,
                            size: 30,
                            color: Colors.redAccent[400],
                          ),
                          Text(
                            'Denunciar usuario',
                            style: TextStyle(color: Colors.redAccent[400]),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      // _delete(context);
                    },
                  ),
                ],
              )),
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: TextButton(
                onPressed: () {},
                child: Text(
                  'Bloquear usuario',
                  style: TextStyle(fontSize: 16),
                ),
                style: raisedButtonStyle),
          ),
        ]),
      ),
    );
  }

  void _onShareIOS(BuildContext context) async {
    final urlApp = 'https://apps.apple.com/mx/app/animal-trader/id1607234312';
    await Share.share(
        'Descarga Animal Trader, la unica App pensada para los dueños del campo \n $urlApp');
  }

  void _onShare(BuildContext context) async {
    final urlApp =
        'https://play.google.com/store/apps/details?id=com.atura.animaltrader';
    await Share.share(
        'Descarga Animal Trader, la unica App pensada para los dueños del campo \n $urlApp');
  }

  // void _delete(BuildContext context) async {
  //   final resp = await Network().deleteData('/post/$anid');
  //   final body = json.decode(resp.body);
  //   if (resp.statusCode == 200) {
  //     Navigator.pop(context);
  //     Navigator.pop(context);
  //     Navigator.pushReplacement(context,
  //         PageRouteBuilder(pageBuilder: (a, b, c) => LayoutPageProfile()));
  //   } else {
  //     if (Platform.isIOS) {
  //       return showDialog(
  //         context: context,
  //         builder: (BuildContext context) {
  //           // return object of type Dialog
  //           return CupertinoAlertDialog(
  //             title: Text('Ha ocurrido un error!'),
  //             content: Text('Intente nuevamente por favor'),
  //             actions: [
  //               CupertinoDialogAction(
  //                   child: Text('Intentar'),
  //                   onPressed: () {
  //                     Navigator.of(context).pop();
  //                   }),
  //             ],
  //           );
  //         },
  //       );
  //     } else {
  //       return showDialog(
  //         context: context,
  //         builder: (BuildContext context) {
  //           // return object of type Dialog
  //           return AlertDialog(
  //             title: Text('Ha ocurrido un error'),
  //             content: Text('Intente nuevamente por favor'),
  //             actions: [
  //               TextButton(
  //                   child: Text('Intentar'),
  //                   onPressed: () {
  //                     Navigator.of(context).pop();
  //                   }),
  //             ],
  //           );
  //         },
  //       );
  //     }
  //   }
  // }
}

Widget _buildHandle(BuildContext context) {
  final theme = Theme.of(context);

  return FractionallySizedBox(
    widthFactor: 0.12,
    child: Container(
      margin: const EdgeInsets.only(
        top: 14.0,
        bottom: 24.0,
      ),
      child: Container(
        height: 5.0,
        decoration: BoxDecoration(
          color: theme.dividerColor,
          borderRadius: const BorderRadius.all(Radius.circular(2.5)),
        ),
      ),
    ),
  );
}
