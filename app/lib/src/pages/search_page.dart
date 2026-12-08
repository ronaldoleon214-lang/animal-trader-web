import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class SearchPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 0,
        toolbarHeight: 110.0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: headerSearch(context),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: gridResult(),
      ),
    );
  }

  Widget headerSearch(BuildContext context) {
    final _estiloBorder =
        new BorderSide(color: Color.fromRGBO(245, 245, 245, 1), width: 1);
    final _estiloRadius = new BorderRadius.circular(10.0);
    final ButtonStyle _raisedTextButton = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 6.0),
      minimumSize: Size(30.0, 30.0),
    );
    final _estiloText = new TextStyle(
        color: Colors.grey, fontSize: 18.0, fontWeight: FontWeight.w500);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: Color.fromRGBO(245, 245, 245, 1),
              contentPadding: EdgeInsets.symmetric(vertical: 0.0),
              prefixIcon: GestureDetector(
                child: Icon(
                  Icons.arrow_back,
                  color: Colors.black,
                ),
                onTap: () => Navigator.of(context).pop(),
              ),
              suffixIcon: GestureDetector(
                child: Icon(
                  Icons.search,
                  color: Color.fromRGBO(196, 196, 196, 1),
                ),
                onTap: () {},
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: _estiloBorder,
                borderRadius: _estiloRadius,
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: _estiloBorder,
                borderRadius: _estiloRadius,
              ),
              hintText: 'Buscar . . .',
              hintStyle: TextStyle(fontSize: 18.0),
            ),
            cursorColor: Color.fromRGBO(196, 196, 196, 1),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              SizedBox(width: 6.0),
              TextButton(
                  child: Text('Todo',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18.0,
                          fontWeight: FontWeight.w500)),
                  style: _raisedTextButton,
                  onPressed: () {}),
              TextButton(
                  child: Text('Beefmaster', style: _estiloText),
                  style: _raisedTextButton,
                  onPressed: () {}),
              TextButton(
                  child: Text('Charolais', style: _estiloText),
                  style: _raisedTextButton,
                  onPressed: () {}),
              TextButton(
                  child: Text('Simmental', style: _estiloText),
                  style: _raisedTextButton,
                  onPressed: () {}),
              TextButton(
                  child: Text('Angus', style: _estiloText),
                  style: _raisedTextButton,
                  onPressed: () {}),
              TextButton(
                  child: Text('Hereford', style: _estiloText),
                  style: _raisedTextButton,
                  onPressed: () {}),
              TextButton(
                  child: Text('Limousin', style: _estiloText),
                  style: _raisedTextButton,
                  onPressed: () {}),
              TextButton(
                  child: Text('Tarentaise', style: _estiloText),
                  style: _raisedTextButton,
                  onPressed: () {}),
              SizedBox(width: 15.0)
            ],
          ),
        )
      ],
    );
  }

  Widget gridResult() {
    return MasonryGridView.count(
      crossAxisCount: 2,
      itemCount: 12,
      itemBuilder: (BuildContext context, int index) =>
          itemsResult(context, '$index'),
      mainAxisSpacing: 10.0,
      crossAxisSpacing: 10.0,
    );
  }

  Widget itemsResult(BuildContext context, String index) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width,
      height: size.height * 0.43,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        image: DecorationImage(
          image: AssetImage('assets/search/search_$index.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
