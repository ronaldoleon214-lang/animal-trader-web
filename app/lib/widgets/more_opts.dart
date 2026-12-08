import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MoreOpts extends StatelessWidget {
  const MoreOpts({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.only(left: 15.0, bottom: 30.0, right: 15.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: SafeArea(
        child: Wrap(alignment: WrapAlignment.center, children: <Widget>[
          _buildHandle(context),
          SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      width: size.width * .44,
                      child: Column(
                        children: [
                          FaIcon(
                            FontAwesomeIcons.arrowUpFromBracket,
                            size: 20,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Compartir',
                          )
                        ],
                      ),
                    ),
                    onTap: () {},
                  ),
                  GestureDetector(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      width: size.width * .44,
                      child: Column(
                        children: [
                          Icon(
                            Icons.link_rounded,
                            size: 30,
                          ),
                          Text(
                            'Obtener enlace',
                          )
                        ],
                      ),
                    ),
                    onTap: () {},
                  ),
                ]),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: GestureDetector(
              child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[200],
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                  width: size.width,
                  child: Text(
                    'Dejar de seguir está cuenta',
                    textAlign: TextAlign.center,
                  )),
              onTap: () {},
            ),
          ),
          GestureDetector(
            child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey[200],
                ),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                width: size.width,
                child: Text(
                  'Eliminar publicación',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.redAccent[400]),
                )),
            onTap: () {},
          ),
        ]),
      ),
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
