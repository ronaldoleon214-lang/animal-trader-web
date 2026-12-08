// ignore_for_file: must_be_immutable, unused_element

import 'dart:convert';
import 'dart:io';

import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:at_animal_trader/widgets/post/capture_post.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _formKey = GlobalKey<FormState>();
var description;
var anid;
var type;

class CreatePost extends StatefulWidget {
  const CreatePost({Key? key, required this.file, required this.typeFile}) : super(key: key);

  final File file;
  final String typeFile;

  @override
  State<CreatePost> createState() => _CreatePostState();
}

class _CreatePostState extends State<CreatePost> {
  final ImagePicker _picker = ImagePicker();
  List<XFile> _imageList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        title: Text(
          'Publicar animal',
          style: TextStyle(
              fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        elevation: 0.0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CapturePost(file: widget.file, typeFile: widget.typeFile),
                  ],
                ),
              ),
              SizedBox(height: 6.0),
              addPhoto(),
              SizedBox(height: 30),
              UploadInfo(),
            ],
          ),
        ),
      ),
    );
  }

  Widget addPhoto() {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ElevatedButton(
            onPressed: () {
              imageSelect();
            },
            child: Icon(Icons.add, color: Colors.white),
            style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              backgroundColor: Colors.lightBlue,
              elevation: 0,
            ),
          ),
        ),
        SizedBox(height: 5),
        Text('Agrega más fotos de la galería a tu publicación'),
      ],
    );
  }

  void imageSelect() async {
    final XFile? selectedImage =
        await _picker.pickImage(source: ImageSource.gallery);
    if (selectedImage != null) {
      _imageList.add(selectedImage);
    }
    setState(() {});
  }

  void _pickVideo() async {
    final XFile? selectVideo =
        await _picker.pickVideo(source: ImageSource.gallery);
    if (selectVideo != null) {
      _imageList.add(selectVideo);
    }
    setState(() {});
  }
}

class UploadInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [FormDescription(), SizedBox(height: 20), BtnSubmit()],
        ),
      ),
    );
  }
}

class FormDescription extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          maxLines: 5,
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Descripción para la publicación',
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
          validator: (descriptionValue) {
            if (descriptionValue == null || descriptionValue.isEmpty) {
              return "Por favor ingresa una descripción";
            } else if (descriptionValue.length < 2) {
              return "La descripción es muy corta";
            }
            description = descriptionValue;
            return null;
          }),
    );
  }
}

class BtnSubmit extends StatelessWidget {
  bool _isMore = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
    //   onPrimary: Colors.white,
    //   primary: Colors.grey,
    //   minimumSize: Size(size.width, 50),
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.circular(10.0),
    //   ),
    // );

    final ButtonStyle subsButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.lightBlue[700],
      minimumSize: Size(size.width, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    void _register() async {
      SharedPreferences localStorage = await SharedPreferences.getInstance();
      anid = json.decode(localStorage.getString('anid') ?? '');
      var data = {
        "description": description,
        "anid": anid,
        "status": 'ACTIVO',
        "type": "POST",
      };

      var res = await Network().setData(data, '/post');
      var body = json.decode(res.body);
      if (res.statusCode == 200) {
        print(body);
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        print(body);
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
        }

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

    return _isMore == true
        ? ElevatedButton(
            child: Text('Publicar',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 20.0)),
            style: subsButtonStyle /*raisedButtonStyle*/,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _register();
                print("exito");
              }
            },
          )
        : ElevatedButton(
            child: Text('Suscribirse',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 20.0)),
            style: subsButtonStyle,
            onPressed: () {
              Navigator.pushNamed(context, '/subscription');
            },
          );
  }
}
