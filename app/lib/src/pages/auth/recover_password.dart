import 'dart:convert';
import 'dart:io';

import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:at_animal_trader/src/pages/auth/login.dart';
import 'package:flutter/services.dart';

class RecoverPassword extends StatefulWidget {
  @override
  State<RecoverPassword> createState() => RecoverPasswordState();
}

class RecoverPasswordState extends State<RecoverPassword> {
  var _formKey = GlobalKey<FormState>();
  var email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(51, 51, 51, 1),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset('assets/logos/at_sm_logo_negative.png', width: 100.0),
          ],
        ),
        automaticallyImplyLeading: false,
        backgroundColor: Color.fromRGBO(51, 51, 51, 1),
        elevation: 0.0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              _shielIcon(context),
              _contentReset(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shielIcon(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Center(
      child: Container(
        width: size.width * 0.24,
        height: size.height * 0.22,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/icons/shield.png'),
          ),
        ),
      ),
    );
  }

  Widget _contentReset(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width,
      padding: EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        children: <Widget>[
          _titleReset(),
          SizedBox(height: 8.0),
          _messageReset(),
          SizedBox(height: 30.0),
          _emailRecord(),
          SizedBox(height: 15.0),
          _btnRecord(context),
          SizedBox(height: 30.0),
          _divider(),
          SizedBox(height: 20.0),
          _redirectRecord(context),
          SizedBox(height: size.height * 0.09),
          _redirectLogin(context),
        ],
      ),
    );
  }

  Widget _titleReset() {
    return Text(
      '¿Tienes problemas para iniciar sesión?',
      style: TextStyle(
          color: Colors.white, fontSize: 22.0, fontWeight: FontWeight.bold),
    );
  }

  Widget _messageReset() {
    return Text(
      'Ingresa tu correo electrónico para que enviemos un enlace y recuperes el acceso a tu cuenta.',
      style: TextStyle(
        color: Colors.white,
        fontSize: 16.0,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _emailRecord() {
    return Container(
      child: TextFormField(
          keyboardType: TextInputType.emailAddress,
          style: new TextStyle(color: Colors.white, fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
            filled: true,
            fillColor: Color.fromRGBO(72, 72, 72, 1),
            hintText: 'Correo electrónico',
            hintStyle: TextStyle(color: Colors.grey),
            prefixIcon:
                Icon(Icons.mail_rounded, color: Colors.white, size: 26.0),
            suffixStyle: TextStyle(fontSize: 18),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(10.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          validator: (emailValue) {
            RegExp regExp = new RegExp(
                r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
            if (emailValue == null || emailValue.isEmpty) {
              return "Por favor ingresa tu correo";
            } else if (regExp.hasMatch(emailValue)) {
              email = emailValue;
            } else {
              return 'Email no es correcto';
            }
            return null;
          }),
    );
  }

  Widget _btnRecord(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Color.fromRGBO(26, 130, 168, 1),
      minimumSize: Size(size.width, 44),
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    return ElevatedButton(
      child: Text('Solicitar enlace de recuperación',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 18.0)),
      style: raisedButtonStyle,
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          _recover();
        }
      },
    );
  }

  Widget _divider() {
    return Row(children: <Widget>[
      Expanded(
        child: new Container(
          margin: const EdgeInsets.only(top: 5.0, right: 20.0),
          child: Divider(
            thickness: 2,
            color: Color.fromRGBO(112, 112, 112, 1),
          ),
        ),
      ),
      Text(
        "Ó",
        style: TextStyle(color: Colors.white, fontSize: 18.0),
      ),
      Expanded(
        child: new Container(
          margin: const EdgeInsets.only(top: 5.0, left: 20.0),
          child: Divider(
            thickness: 2,
            color: Color.fromRGBO(112, 112, 112, 1),
          ),
        ),
      ),
    ]);
  }

  Widget _redirectRecord(BuildContext context) {
    return TextButton(
      child: Text('Crear cuenta nueva',
          style: TextStyle(fontSize: 18.0, color: Colors.white)),
      style: TextButton.styleFrom(foregroundColor: Colors.black45),
      onPressed: () {
        Navigator.pushReplacement(context, _resetPageAnimation());
        Navigator.pushNamed(context, '/signup');
      },
    );
  }

  Widget _redirectLogin(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return TextButton(
      child: Text('Volver al inicio de sesión',
          style: TextStyle(fontSize: 18.0, color: Colors.white)),
      style: TextButton.styleFrom(
        minimumSize: Size(size.width, 48.0),
        foregroundColor: Colors.black45,
        backgroundColor: Colors.grey[800],
      ),
      onPressed: () {
        Navigator.pushReplacement(context, _resetPageAnimation());
      },
    );
  }

  void _recover() async {
    var data = {'email': email};

    var res = await Network().authData(data, '/login/recover');
    var body = json.decode(res.body);

    if (body['code'] == 200) {
      if (!Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return AlertDialog(
              title: Text('Proceso exitoso'),
              content: Text(
                  'Le hemos envíado una liga de recuperación de contraseña a su cuenta de correo, por favor vaya a su email y realice los pasos solicitados'),
              actions: [
                TextButton(
                    child: Text('Salir'),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    }),
              ],
            );
          },
        );
      } else {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return CupertinoAlertDialog(
              title: Text('Proceso exitoso'),
              content: Text(
                  'Le hemos envíado una liga de recuperación de contraseña a su cuenta de correo, por favor vaya a su email y realice los pasos solicitados'),
              actions: [
                CupertinoDialogAction(
                    child: Text('Salir'),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    }),
              ],
            );
          },
        );
      }
    } else {
      if (!Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return AlertDialog(
              title: Text('El correo no existe'),
              content: Text(
                  'No hemos encontrado su cuenta de correo electrónico dentro de nuestros sistemas, por favor de verificar.'),
              actions: [
                TextButton(
                    child: Text('Salir'),
                    onPressed: () {
                      Navigator.of(context).pop();
                    }),
              ],
            );
          },
        );
      } else {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return CupertinoAlertDialog(
              title: Text('El correo no existe'),
              content: Text(
                  'No hemos encontrado su cuenta de correo electrónico dentro de nuestros sistemas, por favor de verificar.'),
              actions: [
                CupertinoDialogAction(
                    child: Text('Salir'),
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
}

Route _resetPageAnimation() {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => Login(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      var begin = Offset(0.0, -1.0);
      var end = Offset.zero;
      var curve = Curves.easeOutCirc;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}
