import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HelpCenter extends StatelessWidget {
  const HelpCenter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final headStyle = TextStyle(
        fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black);

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Text('Centro de ayuda', style: headStyle),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: Colors.grey[50],
        elevation: 0.4,
      ),
      body: HelpCenterCtn(),
    );
  }
}

class HelpCenterCtn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            FirstQuestion(),
            Divider(
              color: Colors.grey[200],
              thickness: 1,
              height: 0,
            ),
            SecondQuestion(),
            Divider(
              color: Colors.grey[200],
              thickness: 1,
              height: 0,
            ),
            /*FirstQuestion(),
            Divider(
              color: Colors.grey[200],
              thickness: 1,
              height: 0,
            ),
            FirstQuestion(),
            Divider(
              color: Colors.grey[200],
              thickness: 1,
              height: 0,
            ),
            FirstQuestion(),
            Divider(
              color: Colors.grey[200],
              thickness: 1,
              height: 0,
            ),*/
          ],
        ),
      ),
    );
  }
}

class FirstQuestion extends StatelessWidget {
  final styleQtn = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
  final styleAnswer = TextStyle(
      fontSize: 14, color: Colors.grey[600], overflow: TextOverflow.ellipsis);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      /*onTap: () {
        Navigator.pushNamed(context, '/questions');
      },*/
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¿Cuentan con una versión de prueba?',
              style: styleQtn,
            ),
            SizedBox(height: 4),
            Text(
              'Si, un 1 mes de prueba para nuevos sucriptores',
              style: styleAnswer,
              softWrap: true,
              maxLines: 1,
            )
          ],
        ),
      ),
    );
  }
}

class SecondQuestion extends StatelessWidget {
  final styleQtn = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
  final styleAnswer = TextStyle(
      fontSize: 14, color: Colors.grey[600], overflow: TextOverflow.ellipsis);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      /*onTap: () {
        Navigator.pushNamed(context, '/questions');
      },*/
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¿Puedo cancelar el servicio cuando quiera?',
              style: styleQtn,
            ),
            SizedBox(height: 4),
            Text(
              'Si, nuestro equipo de soporte te ayudará',
              style: styleAnswer,
              softWrap: true,
              maxLines: 1,
            )
          ],
        ),
      ),
    );
  }
}