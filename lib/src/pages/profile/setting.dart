// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:at_animal_trader/arguments/farm.dart';
import 'package:at_animal_trader/models/user.dart';
import 'package:at_animal_trader/src/pages/ranching/ranching_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as FarmArguments;
    UserModel userModel = args.userModel;

    final headStyle = TextStyle(
        fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.black);

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Text('Configuración', style: headStyle),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: Colors.grey[50],
        elevation: 0.4,
      ),
      body: SafeArea(
        top: false,
        bottom: true,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [contentBody(context, userModel), btnClose(context)],
        ),
      ),
    );
  }

  Widget contentBody(BuildContext context, UserModel userModel) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        children: [
          SizedBox(height: 40),
          account(context, userModel),
          SizedBox(height: 30),
          info(context),
        ],
      ),
    );
  }

  Widget account(BuildContext context, UserModel userModel) {
    final subHeadStyle = TextStyle(
        fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.grey[800]);

    final optStyle = TextStyle(fontSize: 16.0, color: Colors.grey[600]);

    return Column(
      children: [
        Row(
          children: [
            FaIcon(FontAwesomeIcons.solidCircleUser,
                size: 22.0, color: Colors.grey[800]),
            SizedBox(width: 15.0),
            Text('Cuenta', style: subHeadStyle),
          ],
        ),
        SizedBox(height: 10),
        Divider(height: 10, thickness: 1, color: Colors.grey[300]),
        ListTile(
          contentPadding: EdgeInsets.all(0),
          title: Text('Cambiar contraseña', style: optStyle),
          trailing: Icon(Icons.arrow_forward_ios, size: 18.0),
          dense: true,
          onTap: () {
            Navigator.pushNamed(context, '/cpassword');
          },
        ),
        ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: 0),
          title: Text('Perfil de ganadería', style: optStyle),
          trailing: Icon(Icons.arrow_forward_ios, size: 18.0),
          dense: true,
          onTap: () {
            Navigator.pushNamed(context, '/ranchingp',
                arguments: FarmArguments(userModel.uid!, userModel));
          },
        ),
        ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: 0),
          title: Text('Razas de pertenencia', style: optStyle),
          trailing: Icon(Icons.arrow_forward_ios, size: 18.0),
          dense: true,
          onTap: () {
            Navigator.pushNamed(context, '/razas');
          },
        ),
        ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: 0),
          title: Text('Suscripción', style: optStyle),
          trailing: Icon(Icons.arrow_forward_ios, size: 18.0),
          dense: true,
          onTap: () {
            Navigator.pushNamed(context, '/subscription');
          },
        ),
      ],
    );
  }

  Widget info(BuildContext context) {
    final subHeadStyle = TextStyle(
        fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.grey[800]);

    final optStyle = TextStyle(fontSize: 16.0, color: Colors.grey[600]);

    return Column(
      children: [
        Row(
          children: [
            FaIcon(FontAwesomeIcons.circleInfo,
                size: 22.0, color: Colors.grey[800]),
            SizedBox(width: 15.0),
            Text('Información', style: subHeadStyle),
          ],
        ),
        SizedBox(height: 10),
        Divider(height: 10, thickness: 1, color: Colors.grey[300]),
        ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: 0),
          title: Text('Centro de ayuda', style: optStyle),
          trailing: Icon(Icons.arrow_forward_ios, size: 18.0),
          dense: true,
          onTap: () {
            Navigator.pushNamed(context, '/help');
          },
        ),
        ListTile(
          contentPadding: EdgeInsets.all(0),
          title: Text('Términos y condiciones de uso', style: optStyle),
          trailing: Icon(Icons.arrow_forward_ios, size: 18.0),
          dense: true,
          onTap: () {
            Navigator.pushNamed(context, '/termcond');
          },
        ),
      ],
    );
  }

  Widget btnClose(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = TextButton.styleFrom(
      foregroundColor: Color.fromRGBO(240, 28, 35, 1),
      minimumSize: Size(size.width, 60),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
      ),
      elevation: 0.0,
    );

    return TextButton.icon(
      icon: Icon(Icons.logout_outlined, size: 18.0),
      label: Text('Cerrar sesión',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 22.0)),
      style: raisedButtonStyle,
      onPressed: () async {
        SharedPreferences preferences = await SharedPreferences.getInstance();
        await preferences.clear();
        
        Navigator.of(context)
            .pushNamedAndRemoveUntil('/login', (route) => false);
      },
    );
  }
}
