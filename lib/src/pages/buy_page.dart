import 'dart:convert';
import 'dart:io';
import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _formKey = GlobalKey<FormState>();
var description;
var type;
var price;

class BuyPage extends StatelessWidget {
  const BuyPage({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final headStyle = TextStyle(
      fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black);
      
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Text('Compra', style: headStyle),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: Colors.grey[50],
        elevation: 0.4,
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          formWrap(context),
        ],),
      ),
    );
  }

  Widget formWrap(BuildContext context){
    return Form(
      key: _formKey,
      child:
        Padding(
          padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
          child: Column(
            children: [
              SizedBox(height: 30),
              Text('Lorem Ipsum is simply dummy text of the printing and typesetting industry.'),
              SizedBox(height: 30),
              descriptionInput(),
              SizedBox(height: 30),
              montoCash(),
              btnSudmit(context),
            ],
          ),
        ),
      );
  }

  Widget descriptionInput(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Descripción',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 6),
        TextFormField(
          maxLines: 5,
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Escribir descripción...',
            hintStyle: TextStyle(color: Colors.grey),
            suffixStyle: TextStyle(fontSize: 18),
            errorStyle: TextStyle(fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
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
          validator : (descriptionValue){
            if (descriptionValue == null || descriptionValue.isEmpty){
              return "Por favor ingresa una descripción";
            }else if (descriptionValue.length < 2){
              return "La descripción es demasiado pequeña";
            }else if (descriptionValue.length > 100){
              return "La descripción es demasiado grande, solo admiten 100 carácteres";
            }

            description = descriptionValue;
            return null;
          }
        ),
      ],
    );
    
    
  }

  Widget montoCash(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Monto',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 6),
        TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
                vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: '\$000,000,000',
            hintStyle: TextStyle(color: Colors.grey),
            suffixStyle: TextStyle(fontSize: 18),
            errorStyle: TextStyle(fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(6.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromRGBO(240, 28, 35, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Color.fromRGBO(101, 101, 101, 1)),
              borderRadius: BorderRadius.circular(6.0),
            ),
          ),
          validator : (priceValue){
            if (priceValue == null || priceValue.isEmpty){
              return "El presupuesto de compra es requerido";
            }
            price = priceValue;
            return null;
          }
        ),
      ],
    );
  }

  Widget btnSudmit(context){
    final ButtonStyle subsButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.lightBlue[700],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    return ElevatedButton(
      child: Text('Publicar',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 20.0)),
      style: subsButtonStyle /*raisedButtonStyle*/,
      onPressed: () {
        if (_formKey.currentState!.validate()) {
            _register(context);
            print("exito");
        }
        
      },
    );
    
  }

  void _register(context) async {
    
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
    
    var data = {
      "description": description,
      "uid" : uid,
      "status" : 'ACTIVO',
      "price" : price == null ? '0' : price,
      "type" : "COMPRA",
    };
    
    var res = await Network().setData(data, '/post/post-buy');
    var body = json.decode(res.body);
    
    if (res.statusCode == 200) {
      Navigator.pushReplacementNamed(context, '/onsale');
    } else {
      if (!Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return AlertDialog(
              title: Text('Post no publicado'),
              content: Text(
                  'Parece que hubo un error al publicar tu posts, intente nuevamente por favor'),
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
      }else{
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return CupertinoAlertDialog(
              title: Text('Post no publicado'),
              content: Text(
                  'Parece que hubo un error al publicar tu posts, intente nuevamente por favor'),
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
      }
    }
  }

}
