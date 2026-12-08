import 'dart:convert';
import 'dart:io';

import 'package:at_animal_trader/arguments/farm.dart';
import 'package:at_animal_trader/models/user.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RanchingProfile extends StatefulWidget {
  const RanchingProfile({Key? key}) : super(key: key);
  State<RanchingProfile> createState() => RanchinProfileContent();
}

class RanchinProfileContent extends State<RanchingProfile> {
  RanchinProfileContent({Key? key});

  final _formKey = GlobalKey<FormState>();
  var newName;
  var date;
  var baby;
  var web;
  var fb;
  var tk;
  var newEmail;
  var newPhone;

  final headStyle = TextStyle(
      fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black);

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as FarmArguments;
    UserModel userModel = args.userModel;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Text('Ganaderías de Registro', style: headStyle),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: Colors.grey[50],
        elevation: 0.4,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextOptRP(),
                SizedBox(height: 10),
                nameRanch(context, userModel.name),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                dateRanch(context, userModel.birth),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                webRanch(context, userModel.website),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                fbRanch(context, userModel.facebook),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                tiktokRanch(context, userModel.tiktok),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                emailRanch(context, userModel.email),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                phoneRanch(context, userModel.phone),
                SizedBox(height: 40),
                btnPasswrd(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget nameRanch(BuildContext context, dynamic name) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        initialValue: name,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Icon(Icons.gite, color: Colors.grey[800]),
          hintText: 'Nombre de la ganadería',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        validator: (nameValue) {
          if (nameValue == null || nameValue.isEmpty) {
            return "Por favor ingresa un nombre";
          } else if (nameValue.length < 3) {
            return "El nombre es muy corto";
          }
          newName = nameValue;
          return null;
        },
      ),
    );
  }

  Widget dateRanch(BuildContext context, dynamic birth) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        initialValue: birth,
        keyboardType: TextInputType.number,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Icon(Icons.today, color: Colors.grey[800]),
          hintText: 'Año que se fundo',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        validator: (birthValue) {
          date = birthValue;
          return null;
        },
      ),
    );
  }

  Widget babyRanch(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        keyboardType: TextInputType.number,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Icon(Icons.gite, color: Colors.grey[800]),
          hintText: 'Crias',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );
  }

  Widget webRanch(BuildContext context, dynamic website) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        initialValue: website,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Icon(Icons.public, color: Colors.grey[800]),
          hintText: 'Sitio web',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        validator: (webValue) {
          web = webValue;
          return null;
        },
      ),
    );
  }

  Widget fbRanch(BuildContext context, dynamic facebook) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        initialValue: facebook,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Icon(Icons.facebook, color: Colors.grey[800]),
          hintText: 'Facebook',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        validator: (facebookValue) {
          fb = facebookValue;
          return null;
        },
      ),
    );
  }

  Widget tiktokRanch(BuildContext context, dynamic tiktok) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        initialValue: tiktok,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: FaIcon(FontAwesomeIcons.tiktok, color: Colors.grey[800]),
          hintText: 'Tiktok',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        validator: (tiktokValue) {
          tk = tiktokValue;
          return null;
        },
      ),
    );
  }

  Widget emailRanch(BuildContext context, dynamic email) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        initialValue: email,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Icon(Icons.alternate_email, color: Colors.grey[800]),
          hintText: 'Correo electrónico',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        validator: (emailValue) {
          RegExp regExp = new RegExp(
              r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
          if (emailValue == null || emailValue.isEmpty) {
            return "Por favor ingresa tu correo";
          } else if (regExp.hasMatch(emailValue)) {
            newEmail = emailValue;
          } else {
            return 'Email no es correcto';
          }
          return null;
        },
      ),
    );
  }

  Widget phoneRanch(BuildContext context, dynamic phone) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        initialValue: phone,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Icon(Icons.add_ic_call, color: Colors.grey[800]),
          hintText: 'Teléfono',
          contentPadding: const EdgeInsets.only(top: 10.0, bottom: 10),
          suffixStyle: TextStyle(fontSize: 18),
          errorStyle: TextStyle(fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        validator: (phoneValue) {
          RegExp regExp = new RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)');

          if (phoneValue == null || phoneValue.isEmpty) {
            return "Por favor ingresa tu teléfono";
          } else if (!regExp.hasMatch(phoneValue)) {
            return 'Teléfono es invalido';
          }

          newPhone = phoneValue;
          return null;
        },
      ),
    );
  }

  Widget btnPasswrd(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.lightBlue[800],
      minimumSize: Size(size.width * 0.9, 46),
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: ElevatedButton(
        child: Text('Actualizar',
            textAlign: TextAlign.center, style: TextStyle(fontSize: 20.0)),
        style: raisedButtonStyle,
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _updateRanching(context);
          }
        },
      ),
    );
  }

  void _updateRanching(BuildContext context) async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];

    var data = {
      'uid': uid,
      'name': newName,
      'birth': date,
      'website': web,
      'facebook': fb,
      'tiktok': tk,
      'emai': newEmail,
      'phone': newPhone
    };

    var resp = await Network().updateData(data, '/casttle-raising/$uid');
    //final body = json.decode(resp.body);
    //print(body);
    if (resp.statusCode == 200) {
      if (Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return CupertinoAlertDialog(
              title: Text('¡Exitoso!'),
              content: Text('Datos actializados correctamente'),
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
      } else {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return AlertDialog(
              title: Text('¡Exitoso!'),
              content: Text('Datos actualizados correctamente'),
              actions: [
                TextButton(
                    child: Text('Aceptar'),
                    onPressed: () {
                      Navigator.of(context).pop();
                    }),
              ],
            );
          },
        );
      }
    } else {
      if (Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return CupertinoAlertDialog(
              title: Text('Ha ocurrido un error!'),
              content: Text('Sus datos no se han podido actualizar'),
              actions: [
                CupertinoDialogAction(
                    child: Text('Intentar'),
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
            return AlertDialog(
              title: Text('Ha ocurrido un error'),
              content: Text('Sus datos no se han podido actualizar'),
              actions: [
                TextButton(
                    child: Text('Intentar'),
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

class TextOptRP extends StatelessWidget {
  final textStyle = TextStyle(fontSize: 14);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Text(
        'Información sobre tu ganadería',
        style: textStyle,
        textAlign: TextAlign.center,
      ),
    );
  }
}
