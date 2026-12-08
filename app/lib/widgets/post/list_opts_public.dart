// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:io';
import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/src/pages/create_post.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';
//import 'package:video_player/video_player.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


class ListOptsPublic extends StatefulWidget {
  const ListOptsPublic({Key? key}) : super(key: key);

  @override
  State<ListOptsPublic> createState() => _ListOptsPublicState();
}

class _ListOptsPublicState extends State<ListOptsPublic> {
  File? newPictureFile;
  
  final ImagePicker imagePicker = ImagePicker();
  var type_image = "";
  var user;

  Future selImagen(opt) async {
    var pickedFile;

    try {
      // ignore: unused_local_variable
      Map<Permission, PermissionStatus> statuses =
          await [Permission.storage, Permission.camera].request();

      if (await Permission.camera.request().isGranted ||
          await Permission.storage.request().isGranted) {
        switch (opt) {
          case 1:
            pickedFile = await imagePicker.pickImage(
                source: ImageSource.camera, imageQuality: 80);
            type_image = "image";
            break;
          case 2:
            pickedFile = await imagePicker.pickVideo(
                source: ImageSource.camera, maxDuration: Duration(seconds: 60));
            type_image = "video";
            break;
          case 3:
            pickedFile = await imagePicker.pickImage(
                source: ImageSource.gallery, imageQuality: 80);
            type_image = "image";
            break;
          case 4:
            pickedFile = await imagePicker.pickVideo(
                source: ImageSource.gallery,
                maxDuration: Duration(seconds: 30));
            type_image = "video";
            break;
        }
      }

      if (pickedFile != null) {
        Navigator.pop(context);
        setState(() => this.newPictureFile = File(pickedFile.path));

        if(type_image == 'image'){
          uploadImage();
        }else{
          uploadVideo(pickedFile.path);
        }
        
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => CreatePost(file: this.newPictureFile!, typeFile: type_image)));
      } else {
        print('No se selecciono foto/video');
        Navigator.pop(context);
      }
    } catch (e) {}
  }

  Future<void> uploadVideo(filename) async {
    try{  
      SharedPreferences localStorage = await SharedPreferences.getInstance();
      final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
      final res = await Network().setMultiparte('/post/upload-multipart', filename, uid, type_image);
      final response = await http.Response.fromStream(res);

      if (res.statusCode == 200) {
        var body =  jsonDecode(response.body) as Map<String, dynamic>;
        localStorage.setString("anid", json.encode(body['data']['anid']));
      }else{
        print('No se ha podido subir');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> uploadImage() async {
    try {
      List<int> imageBytes = this.newPictureFile!.readAsBytesSync();
      SharedPreferences localStorage = await SharedPreferences.getInstance();

      String baseimage = base64.encode(imageBytes);
      final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];

      var data = {'image': baseimage, "uid": uid, 'type': type_image};
      final res = await Network().setData(data, '/post/store-file');

      print(json.decode(res.body));

      if (res.statusCode == 200) {
        var body = json.decode(res.body);
        localStorage.setString("anid", json.encode(body['data']['anid']));
        print("Todo Correcto");
      } else {
        /**
         * Alerta
         * Mensaje que informe que algo salió mal y que vuelva a intentarlo. El proceso debe terminar aquí
         */
        print("Error al conectarse con el server");
      }
    } catch (e) {
      /**
         * Alerta
         * Mensaje que informe que algo salió mal y que vuelva a intentarlo. El proceso debe terminar aquí
      */
      print("Error al tratar de convertir la image");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 80.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: Wrap(children: <Widget>[
        Container(
          margin: EdgeInsets.all(0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildHandle(context),
              Text('Publicar',
                  style:
                      TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
              SizedBox(height: 15.0),
              Divider(
                height: 0.0,
                thickness: 1,
                color: Colors.grey[200],
              ),
            ],
          ),
        ),
        ListTile(
          leading: FaIcon(FontAwesomeIcons.camera, size: 22.0),
          title: Text('Tomar foto'),
          onTap: () {
            selImagen(1);
          },
        ),
        Divider(
          height: 0.0,
          indent: 60.0,
          thickness: 1,
          color: Colors.grey[200],
        ),
        ListTile(
          leading: FaIcon(FontAwesomeIcons.video, size: 22.0),
          title: Text('Tomar video'),
          onTap: () {
            selImagen(2);
          },
        ),
        Divider(
          height: 0.0,
          indent: 60.0,
          thickness: 1,
          color: Colors.grey[200],
        ),
        ListTile(
          leading: FaIcon(FontAwesomeIcons.photoFilm, size: 22.0),
          title: Text('Elegir foto de la galería'),
          onTap: () {
            selImagen(3);
          },
        ),
        Divider(
          height: 0.0,
          indent: 60.0,
          thickness: 1,
          color: Colors.grey[200],
        ),
        ListTile(
          leading: FaIcon(FontAwesomeIcons.photoFilm, size: 22.0),
          title: Text('Elegir video de la galería'),
          onTap: () {
            selImagen(4);
          },
        ),
        Divider(
          height: 0.0,
          indent: 60.0,
          thickness: 1,
          color: Colors.grey[200],
        ),
      ]),
    );
  }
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
