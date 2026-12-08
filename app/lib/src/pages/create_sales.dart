// ignore_for_file: must_be_immutable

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
const List<String> list = <String>['VENTA', 'COMPRA'];

var race;
var father;
var paternal;
var mother;
var maternal;
var animalBreeding;
var description;
var price;
var anid;
var type;
String dropdownValue = list.first;

class CreateSales extends StatefulWidget {
  const CreateSales({Key? key, required this.file, required this.typeFile}) : super(key: key);

  final File file;
  final String typeFile;

  @override
  State<CreateSales> createState() => _CreateSalesState();
}

class _CreateSalesState extends State<CreateSales> {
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
          'Vender animal',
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

  // Widget _galleryPost(BuildContext context) {
  //   return ListView.builder(
  //     scrollDirection: Axis.horizontal,
  //     itemCount: _imageList.length,
  //     itemBuilder: (BuildContext context, int index) {
  //       return Image.file(File(_imageList[index].path));
  //     },
  //   );
  // }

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
          children: [
            FormRace(),
            FormFather(),
            FormPaternal(),
            FormMother(),
            FormMaternal(),
            FormYearsOld(),
            FormSiniiga(),
            FormRegistration(),
            FormAnimalBreeding(),
            FormDescription(),
            TypePost(),
            AnimalPrice(),
            BtnSubmit()
          ],
        ),
      ),
    );
  }
}

class FormRace extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Raza',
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
          validator: (raceValue) {
            if (raceValue == null || raceValue.isEmpty) {
              return "Por favor ingrese la raza";
            } else if (raceValue.length < 2) {
              return "Tipo de raza muy corto";
            }
            race = raceValue;
            return null;
          }),
    );
  }
}

class FormFather extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Padre',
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
          validator: (raceFather) {
            /*if (raceFather == null || raceFather.isEmpty) {
              return "Por favor ingrese el padre";
            } else if (raceFather.length < 2) {
              return "Tipo de raza muy corto";
            }*/
            father = raceFather;
            return null;
          }),
    );
  }
}

class FormPaternal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Abuelos paternos',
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
          validator: (paternalValue) {
            paternal = paternalValue;
            return null;
          }),
    );
  }
}

class FormMother extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Madre',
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
          validator: (motherValue) {
            /*if (motherValue == null || motherValue.isEmpty) {
              return "Por favor ingresa a la madre";
            } else if (motherValue.length < 2) {
              return "El nombre es muy corto";
            }*/
            mother = motherValue;
            return null;
          }),
    );
  }
}

class FormMaternal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Abuelos maternos',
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
          validator: (maternalValue) {
            maternal = maternalValue;
          }),
    );
  }
}

class FormYearsOld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Edad',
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
          validator: (maternalValue) {
            maternal = maternalValue;
          }),
    );
  }
}

class FormSiniiga extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Siniiga',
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
          validator: (maternalValue) {
            maternal = maternalValue;
          }),
    );
  }
}

class FormRegistration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Registro',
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
          validator: (maternalValue) {
            maternal = maternalValue;
          }),
    );
  }
}

class FormAnimalBreeding extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: TextFormField(
          style: new TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            filled: true,
            fillColor: Colors.grey[200],
            hintText: 'Ganadería',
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
          validator: (animalBreedingValue) {
            /*if (animalBreedingValue == null || animalBreedingValue.isEmpty) {
              return "Por favor ingresa una ganaderia";
            } else if (animalBreedingValue.length < 2) {
              return "El nombre es muy corto";
            }*/
            animalBreeding = animalBreedingValue;
            return null;
          }),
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
            hintText: 'Descripción',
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

class TypePost extends StatefulWidget {
  @override
  State<TypePost> createState() => _DropdownButtonTypeState();
}

class _DropdownButtonTypeState extends State<TypePost>{

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            'Tipo de publicación',
            style: TextStyle (fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          DropdownButton<String>(
            value: dropdownValue,
            icon: const Icon(Icons.arrow_downward),
            isExpanded: true,
            elevation: 16,
            style: const TextStyle(color: Colors.grey),
            underline: Container(
              height: 2,
              color: Colors.lightBlue[700],
            ),
            onChanged: (String? value){
              // This is called when the user selects an item.
              setState(() {
                dropdownValue = value!;
              });
            },
            items: list.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class AnimalPrice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            'Precio del animal',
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
              validator: (priceValue) {
                price = priceValue;
                return null;
              }),
        ],
      ),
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
        "race": race,
        "father": father,
        "paternal": paternal,
        "mother": mother,
        "maternal": maternal,
        "animalBreeding": animalBreeding,
        "description": description,
        "price": price == '' ? '0' : price,
        "anid": anid,
        "status": 'ACTIVO',
        "type": dropdownValue,
      };

      var res = await Network().setData(data, '/post');
      var body = json.decode(res.body);
      
      //print(body);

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
