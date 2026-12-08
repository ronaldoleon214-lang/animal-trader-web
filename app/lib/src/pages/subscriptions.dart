import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _url = 'https://www.animaltrader.xyz/inicio-sesion';

class SubscriptionsPage extends StatelessWidget {
  const SubscriptionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final headStyle = TextStyle(
        fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black);

    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black),
          title: Text('Suscripción', style: headStyle),
          backgroundColor: Colors.white,
          elevation: 1.0,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SwiperCards(),
              SizedBox(height: 10),
              Text(
                'Para poder suscribirte tienes que visitar nuestra página web',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SwiperCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          CardSubFree(),
          CardSubBasic(),
          CardSubStandard(),
        ],
      ),
    );
  }
}

class CardSubFree extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tinyText = TextStyle(
        fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black54);
    final priceText = TextStyle(
        fontSize: 30, fontWeight: FontWeight.w900, color: Colors.black87);
    final strongActListText =
        TextStyle(fontWeight: FontWeight.w600, color: Colors.black);
    final regularActListText =
        TextStyle(fontWeight: FontWeight.w500, color: Colors.black);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
      width: size.width * 0.86,
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(colors: [
              Color(0xFF46a647),
              Color(0xFF7fe380),
              Color(0xFFfff7f8),
              Color(0xFF7fe380),
              Color(0xFF46a647),
            ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        width: size.width,
        height: 500,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(22)),
          child: Column(
            children: [
              Text(
                'Gratuito',
                style: tinyText,
              ),
              Text(
                'Gratis',
                style: priceText,
              ),
              SizedBox(height: 10),
              Divider(
                  thickness: 2,
                  color: Colors.grey[300],
                  indent: 30,
                  endIndent: 30),
              SizedBox(height: 15),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Publicar ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'en feed',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Visualización ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'de animales en venta',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Feed ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'del perfil',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Visualización ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'de ganaderías',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: '-- --',
                      style: regularActListText,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              Expanded(child: Container()),
              BottomOptFree(),
            ],
          ),
        ),
      ),
    );
  }
}

class CardSubBasic extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tinyText = TextStyle(
        fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black54);
    final priceText = TextStyle(
        fontSize: 30, fontWeight: FontWeight.w900, color: Colors.black);
    final strongActListText =
        TextStyle(fontWeight: FontWeight.w600, color: Colors.black);
    final regularActListText =
        TextStyle(fontWeight: FontWeight.w500, color: Colors.black);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
      width: size.width * 0.86,
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(colors: [
              Color(0xFF2280ba),
              Color(0xFF87c6ed),
              Color(0xFFfff7f8),
              Color(0xFF87c6ed),
              Color(0xFF2280ba),
            ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        width: size.width,
        height: 500,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(22)),
          child: Column(
            children: [
              Text(
                'Basico',
                style: tinyText,
              ),
              Text(
                '\$450.00/mes',
                style: priceText,
              ),
              SizedBox(height: 10),
              Divider(
                  thickness: 1,
                  color: Colors.grey[300],
                  indent: 30,
                  endIndent: 30),
              SizedBox(height: 15),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Chat ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'online',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Compra y Venta ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'de animales',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Publicar ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'en Compra y Ventas de animales',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Ganaderias ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'de registro',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Panel ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'Agronegocios',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Publicidad ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'Agropecuaria',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Venta de Productos y Servicios ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'Agropecuarios',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: '-- --',
                      style: regularActListText,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              Expanded(child: Container()),
              BottomOptBasic(),
            ],
          ),
        ),
      ),
    );
  }
}

class CardSubStandard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tinyText = TextStyle(
        fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black54);
    final priceText = TextStyle(
        fontSize: 30, fontWeight: FontWeight.w900, color: Colors.black);
    final strongActListText =
        TextStyle(fontWeight: FontWeight.w600, color: Colors.black);
    final regularActListText =
        TextStyle(fontWeight: FontWeight.w500, color: Colors.black);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
      width: size.width * 0.86,
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(colors: [
              Color(0xFFf01c23),
              Color(0xFFff666d),
              Color(0xFFfff7f8),
              Color(0xFFff666d),
              Color(0xFFf01c23),
            ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        width: size.width,
        height: 500,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(22)),
          child: Column(
            children: [
              Text(
                'Estándar',
                style: tinyText,
              ),
              Text(
                '\$750.00/mes',
                style: priceText,
              ),
              SizedBox(height: 10),
              Divider(
                  thickness: 1,
                  color: Colors.grey[300],
                  indent: 30,
                  endIndent: 30),
              SizedBox(height: 15),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Chat ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'online',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Compra y Venta ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'de animales',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Publicar ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'en Compra y Ventas de animales',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Ganaderias ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'de registro',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Panel ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'Agronegocios',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Publicidad ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'Agropecuaria',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Venta de Productos y Servicios ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'Agropecuarios',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text.rich(
                    TextSpan(
                      text: 'Anuncios ',
                      style: strongActListText,
                      children: [
                        TextSpan(
                          text: 'Publicitarios',
                          style: regularActListText,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              Expanded(child: Container()),
              BottomOptStandard(),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomOptFree extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Color.fromRGBO(217, 217, 217, 1),
      minimumSize: Size(size.width, 42),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    return Container(
      child: Column(
        children: [
          ElevatedButton(
            child: Column(
              children: [
                Text('Suscrito',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black38)),
              ],
            ),
            style: raisedButtonStyle,
            onPressed: () {},
          ),
          SizedBox(height: 4),
          GestureDetector(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Términos y condiciones de uso',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                Icon(
                  Icons.navigate_next,
                  color: Colors.grey,
                  size: 12,
                )
              ],
            ),
            onTap: () {
              Navigator.pushNamed(context, '/termcond');
            },
          )
        ],
      ),
    );
  }
}

class BottomOptBasic extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Color.fromRGBO(240, 28, 35, 1),
      minimumSize: Size(size.width, 42),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    return Container(
      child: Column(
        children: [
          ElevatedButton(
            child: Column(
              children: [
                Text('Visitar web',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            style: raisedButtonStyle,
            onPressed: _launchURL,
          ),
          SizedBox(height: 4),
          GestureDetector(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Términos y condiciones de uso',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                Icon(
                  Icons.navigate_next,
                  color: Colors.grey,
                  size: 12,
                )
              ],
            ),
            onTap: () {
              Navigator.pushNamed(context, '/termcond');
            },
          )
        ],
      ),
    );
  }
}

class BottomOptStandard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Color.fromRGBO(240, 28, 35, 1),
      minimumSize: Size(size.width, 42),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );

    return Container(
      child: Column(
        children: [
          ElevatedButton(
            child: Column(
              children: [
                Text('Visitar web',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            style: raisedButtonStyle,
            onPressed: _launchURL,
          ),
          SizedBox(height: 4),
          GestureDetector(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Términos y condiciones de uso',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                Icon(
                  Icons.navigate_next,
                  color: Colors.grey,
                  size: 12,
                )
              ],
            ),
            onTap: () {
              Navigator.pushNamed(context, '/termcond');
            },
          )
        ],
      ),
    );
  }
}

void _launchURL() async {
  if (!await launch(_url)) throw 'Could not launch $_url';
}
