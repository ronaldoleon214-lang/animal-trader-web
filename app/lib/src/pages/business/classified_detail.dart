import 'dart:convert';

import 'package:at_animal_trader/models/business.dart';
import 'package:at_animal_trader/models/classified.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';


Future<List<Business>> fethcBusiness(int param) async {
  final response = await Network().getData('/business?clasid=$param');
  final body = json.decode(response.body);
  final data = json.encode(body['data']);
  return compute(parseBusiness, data);
}

Future<void> _launchUrl(_url) async {
  if (!await launchUrl(_url)) {
    throw 'Could not launch $_url';
  }
}

Future<void> _makePhoneCall(String phoneNumber) async {
  final Uri launchUri = Uri(
    scheme: 'tel',
    path: phoneNumber,
  );
  await launchUrl(launchUri);
}

String? encodeQueryParameters(Map<String, String> params) {
  return params.entries
      .map((MapEntry<String, String> e) =>
          '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
      .join('&');
}

class ClassifiedDetail extends StatelessWidget {
  const ClassifiedDetail({Key? key, required this.classified})
      : super(key: key);

  final Classified classified;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        backgroundColor: Colors.white30,
        title: Text(
          //'Clasificados',
          '${classified.name}',
          style: TextStyle(
              fontSize: 26.0, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        elevation: 0.0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: FutureBuilder<List<Business>>(
        future: fethcBusiness(classified.clasid),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Ha ocurrido un error"));
          } else if (snapshot.hasData) {
            return BusinessList(business: snapshot.data!);
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}

class BusinessList extends StatelessWidget {
  const BusinessList({Key? key, required this.business}) : super(key: key);

  final List<Business> business;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: business.length,
      itemBuilder: (context, index) {
        return _items(
            context,
            business[index].busid,
            "${business[index].name}",
            "${business[index].sumary}",
            "${business[index].facebook}",
            "${business[index].photo}",
            "${business[index].video}",
            "${business[index].tel}",
            "${business[index].email}");
      },
    );
  }

  Widget _items(BuildContext context, int busid, String name, String summary,
                String facebook, String photo, String video, String tel, String email) {
  
    final size = MediaQuery.of(context).size;

    return Container(
      margin: EdgeInsets.only(top: 15.0, right: 15.0, bottom: 20.0, left: 15.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.all(Radius.circular(14.0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: const Offset(0.0, 0.0),
            blurRadius: 10.0,
            spreadRadius: 1.0,
          ), //BoxShadow
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image(
            width: size.width,
            height: 180.0,
            fit: BoxFit.cover,
            image: NetworkImage(photo),
          ),
          ContentText(textTitle: name, textSummary: summary),
          Divider(
            height: 12.0,
            indent: 15.0,
            endIndent: 15.0,
            thickness: 1,
            color: Colors.grey[200],
          ),
          CallToAction(facebook : facebook, tel : tel, email : email, name : name),
        ],
      ),
    );
  }
}

class ContentText extends StatelessWidget {
  const ContentText(
      {Key? key, required this.textTitle, required this.textSummary})
      : super(key: key);

  final String textTitle;
  final String textSummary;

  @override
  Widget build(BuildContext context) {
    final TextStyle title =
        TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold);
    final TextStyle sumary = TextStyle(fontSize: 14.0);

    return Container(
      margin: EdgeInsets.only(
        top: 15.0,
        left: 15.0,
        bottom: 6.0,
        right: 15.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$textTitle", style: title),
          SizedBox(height: 4),
          Text('$textSummary', style: sumary),
        ],
      ),
    );
  }
}

class CallToAction extends StatelessWidget {
  const CallToAction({ required this.facebook, required this.tel, required this.email, required this.name, Key? key, }) : super(key: key);

  final String facebook;
  final String tel;
  final String email;
  final String name;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final ButtonStyle decorationTextStyle = TextButton.styleFrom(
      foregroundColor: Colors.blueGrey[400],
      alignment: Alignment.center,
      fixedSize: Size(size.width * 0.24, 30),
      padding: EdgeInsets.symmetric(vertical: 5.0),
    );
    final TextStyle textButtons = TextStyle(fontSize: 14.0);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          TextButton.icon(
            onPressed: () {
              _launchUrl(Uri.parse(facebook));
            },
            label: Text('Conectar', style: textButtons),
            icon: Icon(Icons.facebook_sharp, size: 20.0),
            style: decorationTextStyle,
          ),
          TextButton.icon(
              onPressed: () {
                _makePhoneCall(tel);
              },
              label: Text('Contactar', style: textButtons),
              icon: Icon(Icons.call, size: 20.0),
              style: decorationTextStyle),
          TextButton.icon(
              onPressed: () {
                
                final Uri emailLaunchUri = Uri(
                  scheme: 'mailto',
                  path: '$email',
                  query: encodeQueryParameters(<String, String>{
                    'subject': '$name, estoy interesado en su producto',
                  }),
                );
                launchUrl(emailLaunchUri);
              },
              label: Text('Cotizar', style: textButtons),
              icon: Icon(Icons.attach_money_sharp, size: 20.0),
              style: decorationTextStyle),
        ],
      ),
    );
  }
}

