// ignore_for_file: unused_element, must_be_immutable
import 'dart:convert';
import 'dart:io';

import 'package:at_animal_trader/models/user.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfilePage extends StatefulWidget {
  EditProfilePage({Key? key, required this.userModel}) : super(key: key);

  final UserModel userModel;

  @override
  State<EditProfilePage> createState() =>
      _EditProfilePageState(userModel: userModel);
}

class _EditProfilePageState extends State<EditProfilePage> {
  _EditProfilePageState({required this.userModel});
  final _formKey = GlobalKey<FormState>();
  var newName;
  var newBiography;
  var newDirection;

  final UserModel userModel;

  File? newPictureFile;
  final ImagePicker imagePicker = ImagePicker();

  XFile? _imageBannerFile;
  XFile? _imageProfileFile;

  var pickedFileBanner;
  var pickedFileProfile;
  var typeImage = '';

  bool chgColor = false;

  @override
  Widget build(BuildContext context) {
    final keybDetect = MediaQuery.of(context).viewInsets.bottom;
    bool isNeedSafeArea = MediaQuery.of(context).viewPadding.bottom > 0;

    return SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  color: Colors.transparent,
                  height: isNeedSafeArea ? 50 : 24,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                ),
                child: Wrap(children: <Widget>[
                  _headEditProfile(context),
                  Container(
                    height: MediaQuery.of(context).size.height,
                    child: ListView(children: [
                      _photosEditProfile(context),
                      _infoEditProfile(context),
                      Container(
                        height: keybDetect + 100,
                      ),
                    ], shrinkWrap: true),
                  ),
                ]),
              ),
            ],
          ),
        ));
  }

  Widget _headEditProfile(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Text(
              'Cancelar',
              style: TextStyle(fontSize: 18),
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          Text('Editar Perfil',
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
          GestureDetector(
            child: Text('Aceptar',
                style: TextStyle(
                    fontSize: 18,
                    color: chgColor == true ? Colors.blue : Colors.grey)),
            onTap: () {
              if (_formKey.currentState!.validate()) {
                _updateUser(context);
              }
              //Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _photosEditProfile(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width,
      height: 310,
      child: Stack(
        alignment: AlignmentDirectional.topEnd,
        children: [
          InkWell(
            onTap: () {
              _getBannerGallery();
            },
            child: Stack(
              alignment: AlignmentDirectional.center,
              children: [
                Container(
                  foregroundDecoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.64),
                  ),
                  width: size.width,
                  height: 200.0,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: _imageBannerFile == null
                          ? NetworkImage(widget.userModel.background)
                          : FileImage(File(pickedFileBanner.path))
                              as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                    backgroundBlendMode: BlendMode.multiply,
                    color: Colors.black12,
                  ),
                ),
                Icon(
                  Icons.add_a_photo,
                  size: 30.0,
                  color: Colors.white,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 150.0, right: 15),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.0),
                color: Colors.white,
              ),
              padding: EdgeInsets.all(3.0),
              child: InkWell(
                onTap: () {
                  _getProfileGallery();
                },
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: [
                    Container(
                      foregroundDecoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.64),
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      child: CircleAvatar(
                        radius: 68.0,
                        backgroundImage: _imageProfileFile == null
                            ? NetworkImage(widget.userModel.photo)
                            : FileImage(File(pickedFileProfile.path))
                                as ImageProvider,
                        backgroundColor: Colors.grey,
                      ),
                    ),
                    Icon(
                      Icons.add_a_photo,
                      size: 30.0,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

//Change image Banner
  _getBannerGallery() async {
    pickedFileBanner = await imagePicker.pickImage(
        source: ImageSource.gallery, imageQuality: 100);
    if (pickedFileBanner != null) {
      setState(() {
        _imageBannerFile = pickedFileBanner;
        newPictureFile = File(pickedFileBanner.path);
        typeImage = 'background';
        uploadImage();
        chgColor = true;
      });
    }
  }
//Change image Banner

//Change image Profile
  void _getProfileGallery() async {
    pickedFileProfile = await imagePicker.pickImage(
        source: ImageSource.gallery, imageQuality: 100);
    if (pickedFileProfile != null) {
      setState(() {
        _imageProfileFile = pickedFileProfile;
        newPictureFile = File(pickedFileProfile.path);
        typeImage = 'photo';
        uploadImage();
        chgColor = true;
      });
    }
  }

  Future<void> uploadImage() async {
    try {
      List<int> imageBytes = newPictureFile!.readAsBytesSync();
      SharedPreferences localStorage = await SharedPreferences.getInstance();

      String baseimage = base64.encode(imageBytes);
      final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
      var data = {'image': baseimage, 'uid': uid, 'type': typeImage};

      final res = await Network().setData(data, '/profile/store-file');

      if (res.statusCode == 200) {
        print("Todo Correcto");
      }
    } catch (e) {
      print("Error al tratar de convertir la imagen");
    }
  }

  Widget _infoEditProfile(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(
            color: Colors.grey[100],
            height: 4,
            thickness: 1,
          ),
          _formName(context, '${userModel.name}'),
          Divider(
            color: Colors.grey[100],
            height: 0,
            thickness: 1,
          ),
          _formLocation(
              context,
              '${userModel.direction}' == 'null'
                  ? ''
                  : '${userModel.direction}'),
          Divider(
            color: Colors.grey[100],
            height: 4,
            thickness: 1,
          ),
          _formBio(context, '${userModel.biography}'),
        ],
      ),
    );
  }
//Change image Profile

//Change information profile
  Widget _formName(BuildContext context, String name) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
          initialValue: name,
          style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
          decoration: InputDecoration(
            icon: Text(
              'Nombre    ',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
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
          onChanged: (value) {
            setState(() {
              chgColor = true;
            });
          },
          validator: (nameValue) {
            if (nameValue == null || nameValue.isEmpty) {
              return "Por favor ingresa un nombre";
            } else if (nameValue.length < 3) {
              return "El nombre es muy corto";
            }
            newName = nameValue;
            return null;
          }
        ),
    );
  }

  Widget _formLocation(BuildContext context, String direction) {
    return Container(
      padding: EdgeInsets.only(
        left: 15.0,
        right: 15.0,
      ),
      child: TextFormField(
        keyboardType: TextInputType.multiline,
        minLines: 1,
        maxLines: 8,
        initialValue: direction,
        style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
        decoration: InputDecoration(
          icon: Text(
            'Ubicación',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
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
        onChanged: (value) {
          setState(() {
            chgColor = true;
          });
        },
        validator: (dirValue) {
          if (dirValue == null || dirValue.isEmpty) {
            return "Por favor ingresa una dirección";
          } else if (dirValue.length < 3) {
            return "La dirección es muy corta";
          }
          newDirection = dirValue;
          return null;
        }
      ),
    );
  }

  Widget _formBio(BuildContext context, String biography) {
    return Container(
      padding: EdgeInsets.only(left: 15.0, right: 15.0),
      child: TextFormField(
          keyboardType: TextInputType.multiline,
          minLines: 1,
          maxLines: 8,
          initialValue: biography,
          style: new TextStyle(fontSize: 16.0, color: Colors.lightBlue[800]),
          decoration: InputDecoration(
            icon: Text(
              'Biografía ',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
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
          onChanged: (value) {
            setState(() {
              chgColor = true;
            });
          },
          validator: (nameBio) {
            if (nameBio == null || nameBio.isEmpty) {
              return "Por favor ingresa una descripción";
            } else if (nameBio.length < 5) {
              return "La descripción es muy corta";
            }
            newBiography = nameBio;
            return null;
          }),
    );
  }

  void _updateUser(BuildContext context) async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];

    var data = {
      'id': uid,
      'name': newName,
      'biography': newBiography,
      'direction': newDirection
    };

    var res = await Network().setData(data, '/profile/biography');
    if (res.statusCode == 200) {
      if (Platform.isIOS) {
        return showDialog(
          context: context,
          builder: (BuildContext context) {
            // return object of type Dialog
            return CupertinoAlertDialog(
              title: Text('¡Exitoso!'),
              content: Text('Información actializada correctamente'),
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
              content: Text('Información actializada correctamente'),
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
              content: Text('Intente nuevamente por favor'),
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
              content: Text('Intente nuevamente por favor'),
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
//Change information profile

  // Widget _addRace(BuildContext context) {
  //   return Container(
  //     padding: EdgeInsets.only(
  //         top: 15, bottom: MediaQuery.of(context).viewInsets.bottom),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Padding(
  //           padding: EdgeInsets.symmetric(horizontal: 15.0),
  //           child: Text(
  //             'Razas en propiedad',
  //             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         SizedBox(height: 15),
  //         SingleChildScrollView(
  //           scrollDirection: Axis.horizontal,
  //           child: Row(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               SizedBox(width: 10),
  //               _changeRace(
  //                   context, 'assets/famous/famous_1.png', 'Beefmaster'),
  //               _changeRace(context, 'assets/famous/famous_2.png', 'Brune'),
  //               _changeRace(
  //                   context, 'assets/famous/famous_3.png', 'Parthenaise'),
  //               _changeRace(
  //                   context, 'assets/famous/famous_4.png', 'Shorthorn lechero'),
  //               _newRace(context, 'raza'),
  //             ],
  //           ),
  //         ),
  //         _addRaceItem()
  //       ],
  //     ),
  //   );
  // }

  // Widget _changeRace(BuildContext context, String imageItem, String textItem) {
  //   return Container(
  //     width: 70,
  //     margin: EdgeInsets.only(right: 14.0),
  //     child: Column(
  //       children: <Widget>[
  //         InkWell(
  //           onTap: () {},
  //           child: Stack(
  //             alignment: AlignmentDirectional.center,
  //             children: [
  //               Container(
  //                 foregroundDecoration: BoxDecoration(
  //                   color: Colors.black.withOpacity(0.64),
  //                   borderRadius: BorderRadius.circular(100.0),
  //                 ),
  //                 child: CircleAvatar(
  //                   radius: 32.0,
  //                   backgroundImage: AssetImage(imageItem),
  //                   backgroundColor: Colors.grey,
  //                 ),
  //               ),
  //               Icon(
  //                 Icons.add_rounded,
  //                 size: 30.0,
  //                 color: Colors.white,
  //               ),
  //             ],
  //           ),
  //         ),
  //         TextFormField(
  //           initialValue: textItem,
  //           style: new TextStyle(fontSize: 14.0),
  //           decoration: InputDecoration(
  //             errorStyle: TextStyle(fontSize: 14),
  //             enabledBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //             focusedBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //             errorBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //             focusedErrorBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _newRace(BuildContext context, String textItem) {
  //   return Container(
  //     width: 70,
  //     margin: EdgeInsets.only(right: 14.0),
  //     child: Column(
  //       children: <Widget>[
  //         InkWell(
  //           onTap: () {},
  //           child: Stack(
  //             alignment: AlignmentDirectional.center,
  //             children: [
  //               Container(
  //                 foregroundDecoration: BoxDecoration(
  //                   color: Colors.black.withOpacity(0.64),
  //                   borderRadius: BorderRadius.circular(100.0),
  //                 ),
  //                 child: CircleAvatar(
  //                   radius: 32.0,
  //                   backgroundColor: Colors.grey,
  //                 ),
  //               ),
  //               Icon(
  //                 Icons.add_rounded,
  //                 size: 30.0,
  //                 color: Colors.white,
  //               ),
  //             ],
  //           ),
  //         ),
  //         TextFormField(
  //           textAlign: TextAlign.center,
  //           initialValue: textItem,
  //           style: new TextStyle(fontSize: 14.0),
  //           decoration: InputDecoration(
  //             errorStyle: TextStyle(fontSize: 14),
  //             enabledBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //             focusedBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //             errorBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //             focusedErrorBorder: OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.transparent),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // // Widget _addRaceItem() {
  //   final size = MediaQuery.of(context).size;
  //   final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
  //     onPrimary: Colors.white,
  //     primary: Colors.lightBlue[600],
  //     minimumSize: Size(size.width, 36),
  //     padding: EdgeInsets.symmetric(horizontal: 16.0),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(6.0),
  //       side: BorderSide(color: Colors.lightBlue, width: 1),
  //     ),
  //     elevation: 0,
  //   );
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 15.0),
  //     child: OutlinedButton(
  //       child: Text('Agregar otra raza',
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.bold)),
  //       style: raisedButtonStyle,
  //       onPressed: () {},
  //     ),
  //   );
  // }
}
