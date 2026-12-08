import 'dart:io';

import 'package:at_animal_trader/widgets/video_widget.dart';
import 'package:flutter/material.dart';

class CapturePost extends StatelessWidget {
  const CapturePost({Key? key, required this.file, required this.typeFile}) : super(key: key);

  final File file;
  final String typeFile;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: _buildBoxDecoration(),
        width: size.width * 0.8,
        height: size.width - 74.5,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10.0),
          child: getImage(file),
          //Image.file(file, fit: BoxFit.cover),
          
        ),
      ),
    );
  }

  BoxDecoration _buildBoxDecoration() => BoxDecoration(
          color: Colors.black45,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 10,
                offset: Offset(1, 1))
          ]);

  Widget getImage(File? picture) {
    if (picture == null) {
      return Image(
        image: AssetImage('assets/post/post_1.png'),
        fit: BoxFit.cover,
      );
    }

    if(typeFile == 'image'){
      return Image.file(
        file,
        fit: BoxFit.cover,
      );
    }else{
       return VideoWidget(file);
    }
    
  }
}
