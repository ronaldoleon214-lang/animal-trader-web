import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:at_animal_trader/services/api.dart';

import 'package:shared_preferences/shared_preferences.dart';

int id = 1;
bool _isObscure = true;

class SignUp extends StatefulWidget {
  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final _formKey = GlobalKey<FormState>();
  var email;
  var password;
  var name;
  var phone;
  
  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static String? token;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(51, 51, 51, 1),
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(51, 51, 51, 1),
        elevation: 0.0,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          top: false,
          bottom: true,
          child: Column(
            children: <Widget>[
              SizedBox(height: 10.0),
              _mainLogo(context),
              _contentRecord(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mainLogo(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Center(
      child: Container(
        width: size.width * 0.22,
        height: size.height * 0.18,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/logos/at_lg_logo_negative.png'),
          ),
        ),
      ),
    );
  }

  Widget _contentRecord(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
        width: size.width,
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              _indicatorText(context),
              _nameRecord(),
              SizedBox(height: 10.0),
              _phoneRecord(),
              SizedBox(height: 10.0),
              _emailRecord(),
              SizedBox(height: 10.0),
              _passwordRecord(),
              SizedBox(height: 10.0),
              PasswordVRecord(),
              SizedBox(height: 10.0),
              TypeContent(),
              SizedBox(height: 10.0),
              _btnRecord(context),
              SizedBox(height: 5.0),
              TermRecord(),
              SizedBox(height: 10.0),
            ],
          ),
        ));
  }

  Widget _indicatorText(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width,
      margin: EdgeInsets.only(top: 10.0, bottom: 10.0),
      child: Text(
        'Registro',
        style: TextStyle(
            color: Colors.white, fontSize: 24.0, fontWeight: FontWeight.bold),
        textAlign: TextAlign.left,
      ),
    );
  }

  Widget _nameRecord() {
    return Container(
      child: TextFormField(
          style: new TextStyle(color: Colors.white, fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
            filled: true,
            fillColor: Color.fromRGBO(72, 72, 72, 1),
            hintText: 'Nombre completo',
            hintStyle: TextStyle(color: Colors.grey),
            prefixIcon: Icon(Icons.person, color: Colors.white, size: 26.0),
            suffixStyle: TextStyle(fontSize: 18),
            errorStyle: TextStyle(fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(240, 28, 35, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
          ),
          validator: (nameValue) {
            if (nameValue == null || nameValue.isEmpty) {
              return "Por favor ingresa tu nombre";
            } else if (nameValue.length < 3) {
              return "El nombre es muy corto";
            }
            name = nameValue;
            return null;
          }),
    );
  }

  // Widget _userRecord() {
  //   return Container(
  //     child: TextFormField(
  //         style: new TextStyle(color: Colors.white, fontSize: 18.0),
  //         maxLength: 10,
  //         decoration: InputDecoration(
  //           contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
  //           filled: true,
  //           fillColor: Color.fromRGBO(72, 72, 72, 1),
  //           counterStyle: TextStyle(color: Colors.grey),
  //           hintText: 'Nombre de usuario',
  //           hintStyle: TextStyle(color: Colors.grey),
  //           prefixIcon:
  //               Icon(Icons.alternate_email, color: Colors.white, size: 26.0),
  //           suffixStyle: TextStyle(fontSize: 18),
  //           errorStyle: TextStyle(fontSize: 14),
  //           enabledBorder: OutlineInputBorder(
  //             borderSide: BorderSide(color: Colors.transparent),
  //             borderRadius: BorderRadius.circular(6.0),
  //           ),
  //           focusedBorder: OutlineInputBorder(
  //             borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
  //             borderRadius: BorderRadius.circular(6.0),
  //           ),
  //           errorBorder: OutlineInputBorder(
  //             borderSide: BorderSide(color: Color.fromRGBO(240, 28, 35, 1)),
  //             borderRadius: BorderRadius.circular(6.0),
  //           ),
  //           focusedErrorBorder: OutlineInputBorder(
  //             borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
  //             borderRadius: BorderRadius.circular(6.0),
  //           ),
  //         ),
  //         inputFormatters: [
  //           FilteringTextInputFormatter.deny(RegExp(r'[á-úÁ-Ú]')),
  //           FilteringTextInputFormatter.deny(
  //               RegExp(r'[/:;()$&@“”"‘’!?,\|{}~<>€£¥•=+*^%#´]')),
  //           FilteringTextInputFormatter.deny(RegExp('\n')),
  //         ],
  //         validator: (nameValue) {
  //           if (nameValue == null || nameValue.isEmpty) {
  //             return "Por favor ingresa tu nombre de usuario";
  //           } else if (nameValue.length < 3) {
  //             return "El nombre de usuario es sin espacios y sin carácteres especiales";
  //           }
  //           name = nameValue;
  //           return null;
  //         }),
  //   );
  // }

  Widget _phoneRecord() {
    return Container(
      child: TextFormField(
          keyboardType: TextInputType.number,
          style: new TextStyle(color: Colors.white, fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
            filled: true,
            fillColor: Color.fromRGBO(72, 72, 72, 1),
            hintText: 'Teléfono',
            hintStyle: TextStyle(color: Colors.grey),
            prefixIcon: Icon(Icons.local_phone_rounded,
                color: Colors.white, size: 26.0),
            suffixStyle: TextStyle(fontSize: 18),
            errorStyle: TextStyle(fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(240, 28, 35, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
          ),
          validator: (phoneValue) {
            RegExp regExp = new RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)');

            if (phoneValue == null || phoneValue.isEmpty) {
              return "Por favor ingresa tu teléfono";
            } else if (!regExp.hasMatch(phoneValue)) {
              return 'Teléfono es invalido';
            }

            phone = phoneValue;
            return null;
          }),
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
            errorStyle: TextStyle(fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(240, 28, 35, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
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

  Widget _passwordRecord() {
    return Container(
      child: TextFormField(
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
            errorStyle: TextStyle(fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent, width: 0.0),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(240, 28, 35, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
          ),
          validator: (passwordValue) {
            if (passwordValue == null || passwordValue.isEmpty) {
              return "Por favor ingresa tu contraseña";
            } else if (passwordValue.length < 6) {
              return "Tu contraseña es muy pequeña";
            }
            password = passwordValue;
            return null;
          }),
    );
  }

  Widget _btnRecord(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Color.fromRGBO(240, 28, 35, 1),
      minimumSize: Size(size.width, 50),
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6.0),
      ),
    );

    return ElevatedButton(
      child: Text('Regístrase',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 22.0)),
      style: raisedButtonStyle,
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          _register();
        }
      },
    );
  }

  // Widget _divider() {
  //   return Row(children: <Widget>[
  //     Expanded(
  //       child: new Container(
  //         margin: const EdgeInsets.only(top: 5.0, right: 20.0),
  //         child: Divider(
  //           thickness: 2,
  //           color: Color.fromRGBO(112, 112, 112, 1),
  //         ),
  //       ),
  //     ),
  //     Text(
  //       "Ó",
  //       style: TextStyle(color: Colors.white, fontSize: 18.0),
  //     ),
  //     Expanded(
  //       child: new Container(
  //         margin: const EdgeInsets.only(top: 5.0, left: 20.0),
  //         child: Divider(
  //           thickness: 2,
  //           color: Color.fromRGBO(112, 112, 112, 1),
  //         ),
  //       ),
  //     ),
  //   ]);
  // }

  // Widget _rrssRecord() {
  //   final ButtonStyle fbButtonStyle = ElevatedButton.styleFrom(
  //     onPrimary: Colors.white,
  //     primary: Color.fromRGBO(24, 119, 242, 1),
  //     minimumSize: Size(40, 40),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(8.0),
  //     ),
  //   );

  //   final ButtonStyle appleButtonStyle = ElevatedButton.styleFrom(
  //     onPrimary: Colors.white,
  //     primary: Color.fromRGBO(0, 0, 0, 1),
  //     minimumSize: Size(40, 40),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(8.0),
  //     ),
  //   );

  //   final ButtonStyle googleButtonStyle = ElevatedButton.styleFrom(
  //     onPrimary: Colors.blue,
  //     primary: Colors.white,
  //     minimumSize: Size(40, 40),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(8.0),
  //     ),
  //   );

  //   return Column(
  //     children: <Widget>[
  //       Text('Inicia sesión con',
  //           style: TextStyle(
  //               fontSize: 20.0,
  //               color: Colors.white,
  //               fontWeight: FontWeight.bold)),
  //       SizedBox(height: 16.0),
  //       Row(
  //         crossAxisAlignment: CrossAxisAlignment.center,
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: <Widget>[
  //           TextButton(
  //             child: Icon(IconsAT.facebook, color: Colors.white, size: 22.0),
  //             style: fbButtonStyle,
  //             onPressed: () {},
  //           ),
  //           SizedBox(width: 15.0),
  //           TextButton(
  //             child: Icon(IconsAT.apple, color: Colors.white, size: 22.0),
  //             style: appleButtonStyle,
  //             onPressed: () {},
  //           ),
  //           SizedBox(width: 15.0),
  //           TextButton(
  //             child: Icon(IconsAT.google, color: Colors.blue, size: 22.0),
  //             style: googleButtonStyle,
  //             onPressed: () {},
  //           ),
  //         ],
  //       ),
  //     ],
  //   );
  // }

  void _register() async {
    if (!kIsWeb) {
      await Firebase.initializeApp();
      token = await messaging.getToken();
    }

    var data = {
      'email': email,
      'password': password,
      'phone': phone,
      'name': name,
      'key_device' : token,
      'rol': id == 1 ? "CLIENT" : "GANADERIA",
    };

    var res = await Network().authData(data, '/register');
    var body = json.decode(res.body);

    if (res.statusCode == 200) {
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
              title: Text('El correo ya fue registrado'),
              content: Text(
                  'Parece que el correo electrónico que ingresaste pertece a una cuenta. Comprueba y vuelve a intentarlo.'),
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
            title: Text('El correo ya fue registrado'),
            content: Text(
                'Parece que el correo electrónico que ingresaste pertece a una cuenta. Comprueba y vuelve a intentarlo.'),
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

class PasswordVRecord extends StatefulWidget {
  @override
  State<PasswordVRecord> createState() => _PasswordVRecordState();
}

class _PasswordVRecordState extends State<PasswordVRecord> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextFormField(
          obscureText: _isObscure,
          style: new TextStyle(color: Colors.white, fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
            filled: true,
            fillColor: Color.fromRGBO(72, 72, 72, 1),
            hintText: 'Validar contraseña',
            prefixIcon:
                Icon(Icons.lock_rounded, color: Colors.white, size: 26.0),
            hintStyle: TextStyle(color: Colors.grey),
            suffixStyle: new TextStyle(fontSize: 18),
            errorStyle: TextStyle(fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent, width: 0.0),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(240, 28, 35, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            suffixIcon: GestureDetector(
                child: Icon(
                    _isObscure ? Icons.visibility : Icons.visibility_off,
                    color: Color.fromRGBO(101, 101, 101, 1)),
                onTap: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                }),
          ),
          validator: (passwordValue) {
            if (passwordValue == null || passwordValue.isEmpty) {
              return "Por favor valida tu contraseña";
            } else if (passwordValue.length < 6) {
              return "Está contraseña no es similar a la anterior";
            }
            return null;
          }),
    );
  }
}

class TypeContent extends StatefulWidget {
  @override
  State<TypeContent> createState() => _TypeContentState();
}

class _TypeContentState extends State<TypeContent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          'Selecciona tu perfil',
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Radio(
              fillColor: MaterialStateProperty.all(Colors.blue),
              value: 1,
              groupValue: id,
              onChanged: (val) {
                setState(() {
                  id = 1;
                });
              },
            ),
            Text(
              'Personal',
              style: TextStyle(fontSize: 18.0, color: Colors.white),
            ),
            SizedBox(width: 30),
            Radio(
              fillColor: MaterialStateProperty.all(Colors.blue),
              value: 2,
              groupValue: id,
              onChanged: (val) {
                setState(() {
                  id = 2;
                });
              },
            ),
            Text(
              'Ganadería',
              style: TextStyle(fontSize: 18.0, color: Colors.white),
            ),
          ],
        ),
      ]),
    );
  }
}

class TermRecord extends StatefulWidget {
  const TermRecord({Key? key}) : super(key: key);

  @override
  State<TermRecord> createState() => _TermRecordState();
}

class _TermRecordState extends State<TermRecord> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    bool _switchValue = true;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          InkWell(
            child: SizedBox(
              width: size.width * 0.70,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Al crear una cuenta estás aceptando los',
                      style: TextStyle(fontSize: 14.0, color: Colors.white),
                      softWrap: true,
                      textAlign: TextAlign.start),
                  Text('términos y condiciones de uso',
                      style: TextStyle(fontSize: 14.0, color: Colors.blue[300]),
                      softWrap: true,
                      textAlign: TextAlign.start),
                ],
              ),
            ),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {
              Navigator.pushNamed(context, '/termcond');
            },
          ),
          Transform.scale(
            scale: 0.8,
            child: CupertinoSwitch(
              activeColor: Colors.greenAccent[700],
              value: _switchValue,
              onChanged: (bool value) {
                setState(() {
                  _switchValue = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
