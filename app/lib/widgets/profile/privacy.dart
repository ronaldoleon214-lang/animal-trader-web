import 'package:flutter/material.dart';

class Privacy extends StatelessWidget {
  const Privacy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Dialog(
                elevation: 10,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.0)),
                child: Container(
                  constraints: BoxConstraints(maxHeight: 460),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Términos y condiciones de uso',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          Text(
                              'Qui exercitation mollit aliquip adipisicing in pariatur quis cillum proident est velit adipisicing fugiat eu. Labore minim amet quis aute aute consequat qui velit incididunt cillum sit ipsum qui dolor. Enim est dolore minim reprehenderit aute quis laboris ullamco sunt. Ut eu qui non sint mollit consequat deserunt sint.'),
                          SizedBox(height: 10),
                          Text(
                              'Qui exercitation mollit aliquip adipisicing in pariatur quis cillum proident est velit adipisicing fugiat eu. Labore minim amet quis aute aute consequat qui velit incididunt cillum sit ipsum qui dolor. Enim est dolore minim reprehenderit aute quis laboris ullamco sunt. Ut eu qui non sint mollit consequat deserunt sint.'),
                          SizedBox(height: 10),
                          Text(
                              'Qui exercitation mollit aliquip adipisicing in pariatur quis cillum proident est velit adipisicing fugiat eu. Labore minim amet quis aute aute consequat qui velit incididunt cillum sit ipsum qui dolor. Enim est dolore minim reprehenderit aute quis laboris ullamco sunt. Ut eu qui non sint mollit consequat deserunt sint.'),
                          SizedBox(height: 10),
                          Text(
                              'Qui exercitation mollit aliquip adipisicing in pariatur quis cillum proident est velit adipisicing fugiat eu. Labore minim amet quis aute aute consequat qui velit incididunt cillum sit ipsum qui dolor. Enim est dolore minim reprehenderit aute quis laboris ullamco sunt. Ut eu qui non sint mollit consequat deserunt sint.'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                child: Icon(Icons.close),
                style: ButtonStyle(
                  elevation: MaterialStateProperty.all(0),
                  shape: MaterialStateProperty.all(CircleBorder()),
                  backgroundColor: MaterialStateProperty.all(
                      Colors.grey), // <-- Button color
                  overlayColor:
                      MaterialStateProperty.resolveWith<Color?>((states) {
                    if (states.contains(MaterialState.pressed))
                      return Colors.red[600]; // <-- Splash color
                  }),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
