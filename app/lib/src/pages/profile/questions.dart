import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Questions extends StatelessWidget {
  const Questions({Key? key}) : super(key: key);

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
      body: QuestionsCtn(),
    );
  }
}

class QuestionsCtn extends StatelessWidget {
  final styleQtn = TextStyle(fontSize: 18, fontWeight: FontWeight.bold);
  final styleAnswer = TextStyle(fontSize: 16);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          Text(
            '¿Tempor amet irure adipisicing aute non?',
            style: styleQtn,
          ),
          SizedBox(height: 15),
          Text(
            'Esse adipisicing ea officia tempor Lorem cupidatat. Dolore officia ullamco adipisicing tempor in et ea enim. Commodo magna deserunt magna non ut id cupidatat eiusmod sint quis nostrud.\n',
            style: styleAnswer,
            textAlign: TextAlign.center,
          ),
          Text(
            'Esse adipisicing ea officia tempor Lorem cupidatat. Dolore officia ullamco adipisicing tempor in et ea enim. Commodo magna deserunt magna non ut id cupidatat eiusmod sint quis nostrud.',
            style: styleAnswer,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
