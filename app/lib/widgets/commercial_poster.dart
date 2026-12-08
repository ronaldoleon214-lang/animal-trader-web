import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:at_animal_trader/models/posts.dart';
import 'package:flutter/widgets.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// ignore: must_be_immutable
class CommercialPoster extends StatefulWidget {
  /*CommercialPoster(this.text);*/

  const CommercialPoster({Key? key, required this.posts}) : super(key: key);

  final List<Posts> posts;
  final String text = "";
  final bool isExpanded = true;

  @override
  _CommercialPosterState createState() => _CommercialPosterState(posts: posts);
}

class _CommercialPosterState extends State<CommercialPoster> {
  _CommercialPosterState({required this.posts});
  final List<Posts> posts;
  bool like = false;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return _printCommercial(
            context,
            '${posts[index].user.nameUser}',
            '${posts[index].user.photo}',
            '${posts[index].information.biography}',
            '${posts[index].information.description}',
            '${posts[index].information.dateCreation}',
            posts[index].information.gallery,
          );
        });
  }

  Widget _printCommercial(
      BuildContext context,
      String nameUser,
      String photo,
      String biography,
      String description,
      String date,
      List<Gallery> gallery) {
    final size = MediaQuery.of(context).size;

    var heightDimension = size.width - 30;

    return Padding(
        padding: EdgeInsets.only(bottom: 30.0),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: size.width,
                padding: EdgeInsets.all(15.0),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Color.fromRGBO(237, 237, 237, 1),
                      width: 1,
                    ),
                    bottom: BorderSide(
                      color: Color.fromRGBO(237, 237, 237, 1),
                      width: 1,
                    ),
                  ),
                ),
                child: Text(
                  'Publicación sugerida',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
              Container(
                decoration:
                    BoxDecoration(color: Color.fromRGBO(247, 247, 247, 1)),
                padding: EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20.0,
                              backgroundImage: NetworkImage(photo),
                              backgroundColor: Colors.grey,
                            ),
                            SizedBox(width: 10.0),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  '$nameUser',
                                  style: TextStyle(
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Publicado $date',
                                  style: TextStyle(
                                    fontSize: 15.0,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        GestureDetector(
                          child: Icon(Icons.more_vert, size: 30),
                          onTap: () {},
                        )
                      ],
                    ),
                    SizedBox(height: 12.0),
                    Container(
                        width: size.width,
                        height: heightDimension,
                        child: GalleyPost(gallery: gallery)),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          like = true;
                        });
                      },
                      child: Row(
                        children: <Widget>[
                          like == true
                              ? FaIcon(FontAwesomeIcons.solidHeart,
                                  color: Colors.pinkAccent[400], size: 20)
                              : FaIcon(FontAwesomeIcons.heart,
                                  color: Colors.black, size: 20),
                          SizedBox(width: 6.0),
                          Text('10 ',
                              style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                          Text('personas les gusto',
                              style: TextStyle(color: Colors.black)),
                        ],
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.white,
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.all(0),
                      ),
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          ConstrainedBox(
                              constraints: widget.isExpanded
                                  ? new BoxConstraints()
                                  : new BoxConstraints(maxHeight: 58.0),
                              child: new RichText(
                                text: TextSpan(
                                  style: DefaultTextStyle.of(context).style,
                                  children: <TextSpan>[
                                    TextSpan(
                                        text: '$nameUser',
                                        style: TextStyle(
                                            fontSize: 15,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold)),
                                    TextSpan(text: ' '),
                                    TextSpan(
                                      text: '$description',
                                    ),
                                  ],
                                ),
                                softWrap: true,
                                overflow: TextOverflow.fade,
                              )),
                          widget.isExpanded
                              ? new SizedBox()
                              : new GestureDetector(
                                  child: Text('... Ver más',
                                      style:
                                          TextStyle(color: Colors.grey[700])),
                                  onTap: () => setState(
                                      () => false)) //widget.isExpanded = true
                        ]),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}

class GalleyPost extends StatefulWidget {
  GalleyPost({Key? key, required this.gallery}) : super(key: key);

  final List<Gallery> gallery;

  @override
  State<GalleyPost> createState() => _GalleyPostState(gallery: gallery);
}

class _GalleyPostState extends State<GalleyPost>
    with SingleTickerProviderStateMixin {
  _GalleyPostState({required this.gallery});

  late TransformationController controller;
  late AnimationController animationController;
  final List<Gallery> gallery;
  Animation<Matrix4>? animation;

  final double minScale = 1;
  final double maxScale = 4;
  double scale = 1;
  OverlayEntry? entry;

  @override
  void initState() {
    super.initState();

    controller = TransformationController();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    )
      ..addListener(() => controller.value = animation!.value)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          removeOverlay();
        }
      }); // AnimationController
  }

  @override
  void dispose() {
    controller.dispose();
    animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: gallery.length,
      itemBuilder: (context, index) {
        return buildImage(
          context,
          "${gallery[index].name}",
        );
      },
    );
  }

  Widget buildImage(BuildContext context, String name) {
    return Builder(
        builder: (context) => InteractiveViewer(
              transformationController: controller,
              clipBehavior: Clip.none,
              panEnabled: false,
              minScale: minScale,
              maxScale: maxScale,
              onInteractionStart: (details) {
                if (details.pointerCount < 2) return;

                if (entry == null) {
                  showOverlay(context, '$name');
                }
              },
              onInteractionUpdate: (details) {
                if (entry == null) return;

                this.scale = details.scale;
                entry!.markNeedsBuild();
              },
              onInteractionEnd: (details) {
                if (details.pointerCount != 1) return;
                resetAnimation();
              },
              child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Image.network(
                        '$name',
                        fit: BoxFit.cover,
                      ))),
            ));
  }

  void showOverlay(BuildContext context, String image) {
    final renderBox = context.findRenderObject()! as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = MediaQuery.of(context).size;

    entry = OverlayEntry(builder: (context) {
      final double opacity = ((scale - 1) / (maxScale - 2)).clamp(0.04, 0.6);

      return Stack(
        children: [
          Positioned.fill(
              child: Opacity(
            opacity: opacity,
            child: Container(
              color: Colors.black,
            ),
          )),
          Positioned(
              width: size.width,
              left: offset.dx - 15,
              top: offset.dy - 10,
              child: buildImage(context, image)),
        ],
      );
    });

    final overlay = Overlay.of(context);
    overlay!.insert(entry!);
  }

  void removeOverlay() {
    entry?.remove();
    entry = null;
  }

  void resetAnimation() {
    animation = Matrix4Tween(
      begin: controller.value,
      end: Matrix4.identity(),
    ).animate(CurvedAnimation(parent: animationController, curve: Curves.ease));

    animationController.forward(from: 0);
  }
}
