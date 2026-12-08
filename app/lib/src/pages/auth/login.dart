import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/src/bloc/provider.dart';
import 'package:at_animal_trader/src/pages/auth/recover_password.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatelessWidget {

  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static String? token;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Stack(
          children: <Widget>[
            _bgImage(context),
            _boxClipper(context),
            _loginForm(context),
          ],
        ),
      ),
    );
  }

  Widget _loginForm(BuildContext context) {
    final bloc = Provider.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: SafeArea(
            top: false,
            bottom: true,
            child: Column(
              children: <Widget>[
                _mainLogo(context),
                SizedBox(height: 16.0),
                _emailAccess(bloc),
                SizedBox(height: 12.0),
                _passwordAccess(bloc),
                SizedBox(height: 12.0),
                _btnAccess(context, bloc),
                SizedBox(height: 10.0),
                _optnAccess(context),
                Container(
                  margin: const EdgeInsets.only(top: 5.0, bottom: 16.0),
                  child: Divider(
                    thickness: 1,
                    color: Color.fromRGBO(112, 112, 112, 1),
                  ),
                ),
                _terms(context),
                SizedBox(height: 15.0),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _mainLogo(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Center(
      child: Container(
        width: size.width * 0.22,
        height: size.height * 0.22,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/logos/at_lg_logo_negative.png'),
          ),
        ),
      ),
    );
  }

  Widget _emailAccess(LoginBloc bloc) {
    return StreamBuilder(
      stream: bloc.emailStream,
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        return Container(
          child: TextField(
            keyboardType: TextInputType.emailAddress,
            style: new TextStyle(color: Colors.white, fontSize: 18.0),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
              filled: true,
              fillColor: Color.fromRGBO(72, 72, 72, 1),
              hintText: 'Correo electrónico',
              hintStyle: TextStyle(color: Colors.grey),
              prefixIcon: Icon(Icons.person, color: Colors.white, size: 26.0),
              suffixStyle: TextStyle(fontSize: 10.0),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(10.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
            onChanged: bloc.changeEmail,
          ),
        );
      },
    );
  }

  Widget _passwordAccess(LoginBloc bloc) {
    return StreamBuilder(
      stream: bloc.passwordStream,
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        return Container(
          child: TextField(
            obscureText: true,
            style: new TextStyle(color: Colors.white, fontSize: 18.0),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
              filled: true,
              fillColor: Color.fromRGBO(72, 72, 72, 1),
              hintText: 'Contraseña',
              prefixIcon:
                  Icon(Icons.lock_rounded, color: Colors.white, size: 26.0),
              hintStyle: TextStyle(color: Colors.grey),
              suffixStyle: new TextStyle(fontSize: 18),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent, width: 0.0),
                borderRadius: BorderRadius.circular(10.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
            onChanged: bloc.changePassword,
          ),
        );
      },
    );
  }

  Widget _terms(BuildContext context) {
    return InkWell(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Al iniciar sesión aceptas los',
              style: TextStyle(fontSize: 14.0, color: Colors.white54),
              textAlign: TextAlign.start),
          SizedBox(width: 3),
          Text('términos y condiciones de uso.',
              style: TextStyle(fontSize: 14.0, color: Colors.blue[300]),
              textAlign: TextAlign.start),
        ],
      ),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        Navigator.pushNamed(context, '/termcond');
      },
    );
  }

  Widget _btnAccess(BuildContext context, LoginBloc bloc) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Color.fromRGBO(240, 28, 35, 1),
      minimumSize: Size(size.width, 50),
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    return StreamBuilder(
      stream: bloc.formValidStream,
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        return ElevatedButton(
          child: Text('Iniciar sesión',
              textAlign: TextAlign.center, style: TextStyle(fontSize: 22.0)),
          style: raisedButtonStyle,
          onPressed: snapshot.hasData ? () => _login(context, bloc) : null,
        );
      },
    );
  }

  Widget _optnAccess(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          TextButton(
            child: Text('Crear cuenta',
                style: TextStyle(fontSize: 16.0, color: Colors.white)),
            style: TextButton.styleFrom(
              foregroundColor: Colors.black45,
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/signup');
            },
          ),
          TextButton(
            child: Text('¿Olvidaste la contraseña?',
                style: TextStyle(fontSize: 16.0, color: Colors.white)),
            style: TextButton.styleFrom(
              foregroundColor: Colors.black45,
            ),
            onPressed: () {
              Navigator.of(context).pushReplacement(_resetPageAnimation());
            },
          ),
        ],
      ),
    );
  }

  Widget _boxClipper(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ClipPath(
          clipper: OvalTopBorderClipper(),
          child: Container(
            width: size.width,
            height:
                size.width <= 389 ? size.height * 0.505 : size.height * 0.55,
            decoration: BoxDecoration(color: Color.fromRGBO(51, 51, 51, 1)),
          ),
        ),
      ],
    );
  }

  Widget _bgImage(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/img/background_login.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  _login(BuildContext context, LoginBloc bloc) async {
    if (!kIsWeb) {
      await Firebase.initializeApp();
      token = await messaging.getToken();
    }

    var data = {'email': bloc.email, 'password': bloc.password, 'key_device' : token};
    var res = await Network().authData(data, '/login');
    var body = json.decode(res.body);

    if (body['success'] == true) {
      SharedPreferences localStorage = await SharedPreferences.getInstance();
      localStorage.setString('token', json.encode(body['token']));
      localStorage.setString('user', json.encode(body['user']));
      Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
    } else {
      if (kIsWeb || !Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return AlertDialog(
              title: Text(body['message']),
              content: Text(
                  'Parece que el correo electrónico ó la contraseña que ingresaste no pertece a ninguna cuenta. Comprueba y vuelve a intentarlo.'),
              actions: [
                TextButton(
                    child: Text('Cancelar'),
                    onPressed: () {
                      Navigator.of(context).pop();
                    }),
              ],
            );
          },
        );
      }

      return showDialog(
        context: context,
        builder: (BuildContext context) {
          // return object of type Dialog
          return CupertinoAlertDialog(
            title: Text(body['message']),
            content: Text(
                'Parece que el correo electrónico ó la contraseña que ingresaste no pertece a ninguna cuenta. Comprueba y vuelve a intentarlo.'),
            actions: [
              CupertinoDialogAction(
                  child: Text('Cancelar'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  }),
            ],
          );
        },
      );
    }
  }
}

Route _resetPageAnimation() {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => RecoverPassword(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      var begin = Offset(0.0, 1.0);
      var end = Offset.zero;
      var curve = Curves.easeOutQuad;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}

class OvalTopBorderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, 0);
    path.lineTo(0, 40);
    path.quadraticBezierTo(size.width / 4, 0, size.width / 2, 0);
    path.quadraticBezierTo(size.width - size.width / 4, 0, size.width, 40);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }
}
