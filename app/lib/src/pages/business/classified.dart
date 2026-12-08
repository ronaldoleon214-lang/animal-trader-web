import 'dart:convert';

import 'package:at_animal_trader/src/pages/business/classified_detail.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/models/classified.dart';

Future<List<Classified>> fetchClassified() async {
  final response = await Network().getData('/classified');
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parseClassified, "$data");
}

class ClassifiedPage extends StatelessWidget {
  final List<Classified> classified = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Text(
          'Agronegocios',
          style: TextStyle(
              fontSize: 26.0, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0.4,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: FutureBuilder<List<Classified>>(
        future: fetchClassified(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('An error has occurred!'));
          } else if (snapshot.hasData) {
            return ClassifiedList(classified: snapshot.data!);
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}

class ClassifiedList extends StatelessWidget {
  const ClassifiedList({Key? key, required this.classified}) : super(key: key);

  final List<Classified> classified;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: classified.length,
        itemBuilder: (context, index) {
          return _itemClassified(
              context,
              classified[index].clasid,
              '${classified[index].name}',
              '${classified[index].image}',
              classified[index]);
        });
  }

  Widget _itemClassified(BuildContext context, int clasid, String name,
      String image, Classified classified) {
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(10.0),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ClassifiedDetail(classified: classified)),
          );
        },
        splashColor: Colors.black45,
        child: Ink(
          width: size.width,
          height: 160.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            image: DecorationImage(
              colorFilter: ColorFilter.mode(Colors.black54, BlendMode.multiply),
              image: NetworkImage('$image'),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                '$name',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 30.0,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
