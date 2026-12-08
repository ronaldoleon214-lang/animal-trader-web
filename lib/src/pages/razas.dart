import 'dart:convert';
import 'dart:io';

import 'package:at_animal_trader/models/breed.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RazasAddPage extends StatefulWidget {
  @override
  RazasAddPageState createState() => RazasAddPageState();
}

class RazasAddPageState extends State<RazasAddPage> {

  final _formKey = GlobalKey<FormState>();
  BreedModel breedData = new BreedModel(breid: 0, uid: 0);
 
  var breedOne;
  var breedTwo;
  var breedThree;
  var breedFour;
  var breedFive;

  bool circular = true;

  @override
  void initState() {
    super.initState();
    fetchBreed();
  }

  void fetchBreed() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
    final resp = await Network().getData('/user/breed?id=$uid');
    if(this.mounted){
      setState(() {
        final body = json.decode(resp.body);
        breedData = BreedModel.fromJson(body['data']);
        circular = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final headStyle = TextStyle(
        fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
        title: Text('Razas de pertenecia', style: headStyle),
        backgroundColor: Colors.white,
        elevation: 1.0,
      ),
      body: circular? Center(child: CircularProgressIndicator())
      : SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20),
                LabelTextInd(),
                SizedBox(height: 30),
                _firstBreed(context),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                _secondBreed(context),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                _thirdBreed(context),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                _fourthBreed(context),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                _fifthBreed(context),
                Divider(
                  color: Colors.grey[200],
                  thickness: 1,
                  height: 4,
                  indent: 55,
                  endIndent: 15,
                ),
                SizedBox(height: 30),
                btnPasswrd(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _firstBreed(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text('01.-',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          hintText: breedData.breed1 != "" ? breedData.breed1 : 'Raza de pertenencia',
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
        validator: (bOne) {
          breedOne = bOne;
          return null;
        },
      ),
    );
  }

  Widget _secondBreed(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text('02.-',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          hintText: breedData.breed2 != "" ? breedData.breed2 : 'Raza de pertenencia',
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
        validator: (bTwo) {
          breedTwo = bTwo;
          return null;
        },
      ),
    );
  }

  Widget _thirdBreed(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text('03.-',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          hintText: breedData.breed3 != "" ? breedData.breed3 : 'Raza de pertenencia',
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
        validator: (bThree) {
          breedThree = bThree;
          return null;
        },
      ),
    );
  }

  Widget _fourthBreed(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text('04.-',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          hintText: breedData.breed4 != "" ? breedData.breed4 : 'Raza de pertenencia',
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
        validator: (bFour) {
          breedFour = bFour;
          return null;
        },
      ),
    );
  }

  Widget _fifthBreed(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text('05.-',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          hintText: breedData.breed5 != "" ? breedData.breed5 : 'Raza de pertenencia',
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
        validator: (bFive) {
          breedFive = bFive;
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
        child: Text('Agregar',
            textAlign: TextAlign.center, style: TextStyle(fontSize: 20.0)),
        style: raisedButtonStyle,
        onPressed: () {
          if(_formKey.currentState!.validate()){
            _updateBreed(context);
          }
        },
      ),
    );
  }

  void _updateBreed(BuildContext context) async{
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];

    var data = {
      'breed_1' : breedOne,
      'breed_2' : breedTwo,
      'breed_3' : breedThree,
      'breed_4' : breedFour,
      'breed_5' : breedFive,
      'uid' : uid,
    };

    var resp = await Network().setData(data, '/user/breed');

    if(resp.statusCode == 200){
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
    }else{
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

class LabelTextInd extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Ayudanos a encontrar tu perfil',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.lightBlue[800]),
        ),
        SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 44.0),
          child: Text(
            'Agrega 5 de las razas que tengas en pertenecia, para que puedan encontrar tu perfil.',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
