// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';

// class MessagePage extends StatelessWidget {

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         centerTitle: true,
//         iconTheme: IconThemeData(color: Colors.black),
//         backgroundColor: Colors.white,
//         title: Text('Mensajes',
//           style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.black),
//         ),
//         elevation: 0.0,
//         actions: <Widget>[
//           IconButton(
//             // onPressed: () => Navigator.of(context).pop(null),
//             icon: FaIcon(FontAwesomeIcons.edit),
//             onPressed: (){}
//           ),
//         ], systemOverlayStyle: SystemUiOverlayStyle.dark,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: <Widget>[
//             headerSearch(),
//             SizedBox(height: 10.0),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: <Widget>[
//                 _textIndicator('Nuevos mensajes'),
//                 _itemNewMessage(context,'2','Alex Montejo   ','Hoy'),
//                 _textIndicator('Mensajes'),
//                 _itemOldMessage(context,'4','José Luis López','25/05/21'),
//                 _itemOldMessage(context,'3','Miguel Cordova','23/05/21'),
//                 _itemOldMessage(context,'4','José Luis López','25/05/21'),
//                 _itemOldMessage(context,'4','José Luis López','25/05/21'),
//                 _itemOldMessage(context,'3','Miguel Cordova','23/05/21'),
//                 _itemOldMessage(context,'4','José Luis López','25/05/21'),
//                 _itemOldMessage(context,'4','José Luis López','25/05/21'),
//                 _itemOldMessage(context,'3','Miguel Cordova','23/05/21'),
//                 _itemOldMessage(context,'4','José Luis López','25/05/21'),
//                 SizedBox(height: 30.0),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget headerSearch() {
//     final _estiloBorder = new BorderSide(color: Color.fromRGBO(245, 245, 245, 1), width: 1);
//     final _estiloRadius = new BorderRadius.circular(10.0);

//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 15.0),
//           child: TextField(
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: Color.fromRGBO(245, 245, 245, 1),
//               contentPadding: EdgeInsets.symmetric(vertical: 0.0),
//               prefixIcon: Icon(Icons.search, color: Color.fromRGBO(196, 196, 196, 1),),
//               enabledBorder: OutlineInputBorder(
//                 borderSide: _estiloBorder,
//                 borderRadius: _estiloRadius,
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderSide: _estiloBorder,
//                 borderRadius: _estiloRadius,
//               ),
//               hintText: 'Buscar . . .',
//               hintStyle: TextStyle(fontSize: 18.0),
//             ),
//             cursorColor: Color.fromRGBO(196, 196, 196, 1),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _textIndicator(String indicator) {
//     final _stIndicator = TextStyle(fontSize: 22.0, color: Colors.grey, fontWeight: FontWeight.bold);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
//       child: Text('$indicator', style: _stIndicator),
//     );
//   }

//   Widget _itemNewMessage(BuildContext context, String number, String name, String date) {
//     final size = MediaQuery.of(context).size;

//     final _userMsg = TextStyle(fontSize: 18.0, color: Colors.black, fontWeight: FontWeight.bold);
//     final _newMsg = TextStyle(fontSize: 15.0, color: Colors.black);
//     final _dateMsg = TextStyle(fontSize: 14.0, color: Colors.grey);

//     return Slidable(
//       actionPane: SlidableDrawerActionPane(),
//       actionExtentRatio: 0.25,
//       child: Container(
//         color: Colors.white,
//         child: ListTile(
//           leading: CircleAvatar(
//             radius: 24.0,
//             backgroundImage: AssetImage('assets/profile/profile_$number.png'),
//             backgroundColor: Colors.grey,
//           ),
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Stack(children: <Widget>[
//                   Positioned(  // draw a red marble
//                     top: 0.0,
//                     right: 0.0,
//                     child: new Icon(Icons.circle, size: 8.0, 
//                       color: Colors.redAccent),
//                   ),
//                   Text('$name', style: _userMsg),
//                 ],
//               ),
//               Text('$date', style: _dateMsg),
//             ],
//           ),
//           subtitle: Container(
//             constraints: BoxConstraints(maxWidth: size.width * 0.54),
//             child: Text(
//               'Mauris elementum, orci condimentum lacinia sagittis, justo est tempor justo, ut eleifend dolor mauris vitae ante.',
//               style: _newMsg, 
//               overflow: TextOverflow.ellipsis,
//               maxLines: 1,
//               softWrap: false,
//             ),
//           ),
//         ),
//       ),
//       secondaryActions: <Widget>[
//         IconSlideAction(
//           caption: 'Leído',
//           color: Colors.lightBlue[700],
//           icon: Icons.drafts_rounded,
//           onTap: (){},
//         ),
//         IconSlideAction(
//           caption: 'Eliminar',
//           color: Colors.red,
//           icon: Icons.delete,
//           onTap: (){},
//         ),
//       ],
//     );
//   }

//   Widget _itemOldMessage(BuildContext context, String number, String name, String date) {
//     final size = MediaQuery.of(context).size;

//     final _userMsg = TextStyle(fontSize: 18.0, color: Colors.black, fontWeight: FontWeight.bold);
//     final _lastMsg = TextStyle(fontSize: 15.0, color: Colors.grey);
//     final _dateMsg = TextStyle(fontSize: 14.0, color: Colors.grey);

//     return Slidable(
//       actionPane: SlidableDrawerActionPane(),
//       actionExtentRatio: 0.25,
//       child: Container(
//         color: Colors.white,
//         child: ListTile(
//           leading: CircleAvatar(
//             radius: 24.0,
//             backgroundImage: AssetImage('assets/profile/profile_$number.png'),
//             backgroundColor: Colors.grey,
//           ),
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('$name', style: _userMsg),
//               Text('$date', style: _dateMsg),
//             ],
//           ),
//           subtitle: Container(
//             constraints: BoxConstraints(maxWidth: size.width * 0.54),
//             child: Text(
//               'Mauris elementum, orci condimentum lacinia sagittis, justo est tempor justo, ut eleifend dolor mauris vitae ante.',
//               style: _lastMsg, 
//               overflow: TextOverflow.ellipsis,
//               maxLines: 1,
//               softWrap: false,
//             ),
//           ),
//         ),
//       ),
//       secondaryActions: <Widget>[
//         IconSlideAction(
//           caption: 'Leído',
//           color: Colors.lightBlue[700],
//           icon: Icons.drafts_rounded,
//           onTap: (){},
//         ),
//         IconSlideAction(
//           caption: 'Eliminar',
//           color: Colors.red,
//           icon: Icons.delete,
//           onTap: (){},
//         ),
//       ],
//     );
//   }
// }