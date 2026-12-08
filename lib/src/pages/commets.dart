import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'package:at_animal_trader/models/commentary.dart';
import 'package:at_animal_trader/services/api.dart';

class CommentsPage extends StatelessWidget {
  const CommentsPage(
      {Key? key,
      required this.anid,
      required this.uidProfile,
      required this.photoProfile})
      : super(key: key);

  final int anid;
  final int uidProfile;
  final String photoProfile;

  @override
  Widget build(BuildContext context) {
    final headStyle = TextStyle(
        fontSize: 18.0, fontWeight: FontWeight.bold, color: Colors.black);

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Text('Comentarios', style: headStyle),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: Colors.grey[50],
        elevation: 0.4,
      ),
      body: SafeArea(
        child: Stack(
          alignment: AlignmentDirectional.bottomStart,
          children: [
            CommentsContent(anid, uidProfile, photoProfile),
            BarComment(anid, uidProfile, photoProfile)
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class CommentsContent extends StatelessWidget {
  CommentsContent(this.anid, this.uidProfile, this.photoProfile);

  final int anid;
  final int uidProfile;
  final String photoProfile;
  List<CommentaryModel> commentaries = [];

  Future<List<CommentaryModel>> fetchCommentaries() async {
    final response = await Network().getData("/posts/comments/$anid");
    final body = json.decode(response.body);
    final data = json.encode(body['data']);
    return compute(parseComentary, "$data");
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(bottom: 70),
        child: FutureBuilder<List<CommentaryModel>>(
            future: (fetchCommentaries()),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Center(child: Text('An error has occurred!'));
              } else if (snapshot.hasData) {
                commentaries = snapshot.data!;
                return ListView.builder(
                    itemCount: commentaries.length,
                    itemBuilder: (context, index) {
                      return CommentaryContent(
                        commentaries[index].user == null
                            ? "General"
                            : commentaries[index].user,
                        commentaries[index].commentary,
                        commentaries[index].dateCreation,
                        commentaries[index].photo,
                        commentaries[index].comenid,
                        anid,
                        uidProfile,
                        photoProfile,
                      );
                    });
              } else {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
            }));
  }
}

class CommentaryContent extends StatefulWidget {
  CommentaryContent(this.user, this.commentary, this.dateCreation, this.photo,
      this.comenid,this.anid, this.uidProfile, this.photoProfile);

  final String user;
  final String commentary;
  final String dateCreation;
  final String photo;
  final int comenid;
  final int anid;
  final int uidProfile;
  final String photoProfile;

  @override
  State<CommentaryContent> createState() =>
      _CommentaryContentState(anid, uidProfile, photoProfile);
}

class _CommentaryContentState extends State<CommentaryContent> {
  _CommentaryContentState(this.anid, this.uidProfile, this.photoProfile);

  final int anid;
  final int uidProfile;
  final String photoProfile;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        extentRatio: 0.20,
        motion: BehindMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              deleteCommentary(widget.comenid);
              setState(() {
                Navigator.pushReplacement(
                    context,
                    PageRouteBuilder(
                        pageBuilder: (a, b, c) => CommentsPage(
                            anid: anid,
                            uidProfile: uidProfile,
                            photoProfile: photoProfile)));
              });
            },
            backgroundColor: Color(0xFFFE4A49),
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Eliminar',
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16.0,
              backgroundImage: NetworkImage('${widget.photo}'),
              backgroundColor: Colors.grey,
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: <TextSpan>[
                      TextSpan(
                          text: '${widget.user}',
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold)),
                      TextSpan(text: ' '),
                      TextSpan(
                        text: '${widget.commentary}',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  softWrap: true,
                  overflow: TextOverflow.fade,
                ),
                SizedBox(height: 6),
                Text(
                  '${widget.dateCreation}',
                  style: TextStyle(fontSize: 12.0, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFeeeeee),
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

void doNothing(BuildContext context) {}

class BarComment extends StatefulWidget {
  BarComment(this.anid, this.uidProfile, this.photoProfile);

  final int anid;
  final int uidProfile;
  final String photoProfile;

  @override
  State<BarComment> createState() =>
      _BarCommentState(anid, uidProfile, photoProfile);
}

class _BarCommentState extends State<BarComment> {
  _BarCommentState(this.anid, this.uidProfile, this.photoProfile);

  final int anid;
  final int uidProfile;
  final String photoProfile;

  late TextEditingController _inputController;

  @override
  void initState() {
    _inputController = TextEditingController()
      ..addListener(() {
        setState(() {});
      });
    super.initState();
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFeeeeee),
              width: 1,
            ),
          )),
      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 15.0),
      child: TextFormField(
        keyboardType: TextInputType.text,
        controller: _inputController,
        autofocus: false,
        autocorrect: false,
        decoration: new InputDecoration(
          filled: true,
          fillColor: Colors.white,
          icon: CircleAvatar(
            radius: 22.0,
            backgroundImage: NetworkImage('$photoProfile'),
            backgroundColor: Colors.grey,
          ),
          hintText: 'Agregar un comentario...',
          hintStyle: TextStyle(
              color: Colors.grey, fontWeight: FontWeight.w100, fontSize: 14),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(100.0)),
              borderSide: BorderSide(color: Colors.grey)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(100.0)),
              borderSide: BorderSide(color: Color(0xFFeeeeee))),
          suffixIcon: TextButton(
            onPressed: () {
              var text = _inputController.text;
              saveCommentary(anid, uidProfile, '$text');
              _inputController.clear();
              setState(() {
                Navigator.pushReplacement(
                    context,
                    PageRouteBuilder(
                        pageBuilder: (a, b, c) => CommentsPage(
                            anid: anid,
                            uidProfile: uidProfile,
                            photoProfile: photoProfile)));
              });
            },
            style: TextButton.styleFrom(
                splashFactory: NoSplash.splashFactory,
                shape: StadiumBorder(),
                padding: EdgeInsets.only(right: 15)),
            child: Text('Comentar',
                style: TextStyle(
                    color: _inputController.text.length > 0
                        ? Colors.blue
                        : Colors.grey)),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 15),
        ),
      ),
    );
  }
}

Future<void> saveCommentary(int anid, int uid, String commentary) async {
  final data = {'anid': anid, 'uid': uid, 'commentary': commentary};
  final response = await Network().setData(data, '/posts/comments');
  //final body = json.decode(response.body);
  if (response.statusCode == 200) {
    print(1);
  } else {
    print(2);
  }
  //final data = json.encode(body['data']);
}

Future<void> deleteCommentary(int comenid) async {
  final response = await Network().deleteData('/posts/comments/$comenid');
  if (response.statusCode == 200) {
    print(response.body);
  } else {
    print(response.body);
  }
  //final data = json.encode(body['data']);
}
