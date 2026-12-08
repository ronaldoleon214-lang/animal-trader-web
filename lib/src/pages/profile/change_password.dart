// ignore_for_file: dead_code

import 'dart:convert';
import 'dart:io';

import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChangePassword extends StatefulWidget {
  @override
  State<ChangePassword> createState() => NewPassw();
}

class NewPassw extends State<ChangePassword> {
  final _formKey = GlobalKey<FormState>();
  var password;
  var newPassword;
  var repeatNewPassword;

  @override
  Widget build(BuildContext context) {
    final headStyle = TextStyle(
        fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black);

    return Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.black),
          title: Text('Cambiar contraseña', style: headStyle),
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          backgroundColor: Colors.grey[50],
          elevation: 0.4,
        ),
        body: SafeArea(
            child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  formAPasswrd(context),
                  SizedBox(height: 5),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.0),
                    child: GestureDetector(
                      onTap: () {},
                      child: Text(
                        '¿Olvidaste tu contraseña?',
                        style: TextStyle(color: Colors.lightBlue[800]),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(
                    color: Colors.grey[200],
                    thickness: 1,
                  ),
                  newPass(context),
                  Divider(
                    color: Colors.grey[100],
                    thickness: 1,
                    height: 0,
                    indent: 15,
                    endIndent: 15,
                  ),
                  confirmNewPass(context),
                  Divider(
                    color: Colors.grey[200],
                    thickness: 1,
                  ),
                ],
              ),
              bottomSave(context),
            ],
          ),
        )));
  }

  Widget formAPasswrd(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        obscureText: true,
        autocorrect: false,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text(
            'Contraseña actual       ',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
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
        validator: (pass) {
          if (pass == null || pass.isEmpty) {
            return "Por favor ingresa un nombre";
          } else if (pass.length < 3) {
            return "El nombre es muy corto";
          }
          password = pass;
          return null;
        },
      ),
    );
  }

  Widget newPass(BuildContext context) {
    bool _isObscure = true;

    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        obscureText: _isObscure,
        autocorrect: false,
        style: new TextStyle(fontSize: 15.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text(
            'Nueva contraseña       ',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          hintText: 'Al menos 8 caracteres',
          contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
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
          suffixIcon: GestureDetector(
              child: Icon(_isObscure ? Icons.visibility : Icons.visibility_off),
              onTap: () {
                setState(() {
                  _isObscure = !_isObscure;
                });
              }),
        ),
        validator: (nPass) {
          if (nPass == null || nPass.isEmpty) {
            return "Por favor ingresa un nombre";
          } else if (nPass.length < 3) {
            return "El nombre es muy corto";
          }
          newPassword = nPass;
          return null;
        },
      ),
    );
  }

  Widget confirmNewPass(BuildContext context) {
    bool _isObscure = true;

    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        obscureText: _isObscure,
        autocorrect: false,
        style: new TextStyle(fontSize: 15.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text(
            'Confirmar contraseña',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          hintText: 'Al menos 8 caracteres',
          contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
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
          suffixIcon: GestureDetector(
              child: Icon(_isObscure ? Icons.visibility : Icons.visibility_off),
              onTap: () {
                setState(() {
                  _isObscure = !_isObscure;
                });
              }),
        ),
        validator: (rNPass) {
          if (rNPass == null || rNPass.isEmpty) {
            return "Por favor ingresa un nombre";
          } else if (rNPass.length < 3) {
            return "El nombre es muy corto";
          } else if (rNPass != newPassword) {
            return "Las contraseñas no coinciden";
          }
          repeatNewPassword = rNPass;
          return null;
        },
      ),
    );
  }

  Widget bottomSave(BuildContext context) {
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
        child: Text('Cambiar',
            textAlign: TextAlign.center, style: TextStyle(fontSize: 20.0)),
        style: raisedButtonStyle,
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _updatePassword(context);
          }
        },
      ),
    );
  }

  void _updatePassword(BuildContext context) async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final email = jsonDecode(localStorage.getString('user') ?? '')['email'];

    var data = {
      'password': password,
      'new_password': newPassword,
      'repeat_password': repeatNewPassword,
      'email': "$email"
    };

    var res = await Network().setData(data, '/user/newpassword');
    //final body = json.decode(res.body);
    //print(data);
    if (res.statusCode == 200) {
      if (Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return CupertinoAlertDialog(
              title: Text('¡Exitoso!'),
              content: Text('Contraseña actializada correctamente'),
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
              content: Text('Contraseña actializada correctamente'),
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
              content: Text('Su contraseña anterior no es correcta'),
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
              content: Text('Su contraseña anterior no es correcta'),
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
