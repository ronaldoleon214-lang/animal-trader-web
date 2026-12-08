import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SubsPersonal extends StatelessWidget {
  const SubsPersonal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                BackgroundText(),
                Padding(
                  padding:
                      EdgeInsets.only(top: 15, right: 15, bottom: 10, left: 15),
                  child: Text(
                      'Lorem proident eiusmod duis et enim nulla eiusmod quis amet. Consectetur excepteur et aliqua laboris. Dolor pariatur ex aliqua duis duis ex laborum adipisicing veniam.'),
                ),
                SubsPackage(
                  subsName: 'Basica',
                  subsPrice: '\$9.99/facturados mensualmente',
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  priceColor: Colors.black54,
                ),
                SubsPackage(
                  subsName: 'Estándar',
                  subsPrice: '\$19.99/facturados mensualmente',
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  priceColor: Colors.black54,
                ),
                SubsPackage(
                  subsName: 'Empresarial',
                  subsPrice: '\$29.99/facturados mensualmente',
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  priceColor: Colors.black54,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'El plan se renueva automáticamente cada mes.',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            BottomOpt(),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class BackgroundText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 140,
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/subs/bg_subs_2.png'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black54, BlendMode.multiply),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 98),
          Text('Suscripción Personal',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class SubsPackage extends StatelessWidget {
  final String subsName;
  final String subsPrice;
  final Color bgColor;
  final Color textColor;
  final Color priceColor;

  const SubsPackage({
    Key? key,
    required this.subsName,
    required this.subsPrice,
    required this.bgColor,
    required this.textColor,
    required this.priceColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
          color: this.bgColor,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 8,
                offset: Offset(1, 1))
          ]),
      child: Container(
        padding: EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(this.subsName,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: this.textColor,
                    )),
                Text(this.subsPrice,
                    style: TextStyle(
                      color: this.priceColor,
                    )),
              ],
            ),
            FaIcon(FontAwesomeIcons.solidCircleCheck,
                size: 30, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class BottomOpt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Color.fromRGBO(240, 28, 35, 1),
      minimumSize: Size(size.width, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        children: [
          ElevatedButton(
            child: Text('Suscribirse',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            style: raisedButtonStyle,
            onPressed: () {},
          ),
          SizedBox(height: 6),
          GestureDetector(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Términos y condiciones de uso',
                    style: TextStyle(color: Colors.grey)),
                Icon(
                  Icons.navigate_next,
                  color: Colors.grey,
                )
              ],
            ),
            onTap: () {},
          )
        ],
      ),
    );
  }
}
