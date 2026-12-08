import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Advertising extends StatelessWidget {
  Advertising({required this.image});

  String image;

  // Like & Dislike

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Dialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0)),
                child: Container(
                  constraints: BoxConstraints(maxWidth: 300, maxHeight: 300),
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Container(
                      width: size.width,
                      height: size.width,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage('$image'),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
