// ignore_for_file: unused_local_variable, unused_element
import 'dart:convert';

import 'package:at_animal_trader/arguments/farm.dart';
import 'package:at_animal_trader/models/user.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:at_animal_trader/widgets/post/shared_list.dart';
import 'package:at_animal_trader/services/api.dart';
import 'package:at_animal_trader/src/pages/commets.dart';
import 'package:at_animal_trader/models/posts.dart';
import 'package:video_player/video_player.dart';

// ignore: must_be_immutable
class PostAnimal extends StatefulWidget {
  /*PostAnimal(this.text);*/
  const PostAnimal(
      this.anid,
      this.nameUser,
      this.photo,
      this.uid,
      this.biography,
      this.description,
      this.date,
      this.likes,
      this.islikes,
      this.gallery,
      this.allComments,
      this.comment,
      this.photoProfile,
      this.uidProfile);

  final int anid;
  final String nameUser;
  final String photo;
  final int uid;
  final String biography;
  final String description;
  final String date;
  final int likes;
  final bool islikes;
  final List<Gallery> gallery;
  final int allComments;
  final List<dynamic> comment;
  final String photoProfile;
  final int uidProfile;
  final String text = "";
  final bool isExpanded = true;

  @override
  _PostAnimalState createState() => _PostAnimalState(
      anid: anid,
      nameUser: nameUser,
      photo: photo,
      uid: uid,
      biography: biography,
      description: description,
      date: date,
      likes: likes,
      islikes: islikes,
      gallery: gallery,
      allComments: allComments,
      comment: comment,
      photoProfile: photoProfile,
      uidProfile: uidProfile);
}

class _PostAnimalState extends State<PostAnimal> {
  _PostAnimalState(
      {required this.anid,
      required this.nameUser,
      required this.photo,
      required this.uid,
      required this.biography,
      required this.description,
      required this.date,
      required this.likes,
      required this.islikes,
      required this.gallery,
      required this.allComments,
      required this.comment,
      required this.photoProfile,
      required this.uidProfile});

  final int anid;
  final String nameUser;
  final String photo;
  final int uid;
  final String biography;
  final String description;
  final String date;
  int likes;
  bool islikes;
  final List<Gallery> gallery;
  int allComments;
  final List<dynamic> comment;
  final String photoProfile;
  final int uidProfile;
  UserModel userModel = new UserModel(grid: []);

  // Like & Dislike
  Future<void> saveLike(bool status, int anid) async {
    setState(() {
      islikes = status;
    });

    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final uid = jsonDecode(localStorage.getString('user') ?? '')['uid'];
    var data = {'type': '$status', "anid": anid, 'uid': uid};
    final response = await Network().setData(data, '/post/likes');
    final body = json.decode(response.body);
    var allLikes = json.encode(body['allLikes']);

    if (response.statusCode == 200) {
      if (this.mounted) {
        setState(() {
          likes = int.parse(allLikes);
        });
      }
    } else {
      if (this.mounted) {
        setState(() {
          islikes = !status;
        });
      }
    }
  }

  void fetchUser(uid) async {
    final response = await Network().setData({'id': uid}, '/users/search');
    final body = json.decode(response.body);
    if (this.mounted) {
      setState(() {
        userModel = UserModel.fromJson(body['data']);
      });
    }
  }

  void _sharedBottomSheet(BuildContext context, String description,
      String nameUser, int anid, int uid) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext bc) {
          return SharedList(
              description: description,
              nameUser: nameUser,
              anid: anid,
              uid: uid);
        });
  }

  @override
  Widget build(BuildContext context) {
    return _printAnimal(
        context,
        anid,
        nameUser,
        photo,
        biography,
        description,
        date,
        likes,
        islikes,
        gallery,
        allComments,
        comment,
        photoProfile,
        uidProfile);
  }

  Widget _printAnimal(
      BuildContext context,
      final int anid,
      String nameUser,
      String photo,
      String biography,
      String description,
      String date,
      int likes,
      bool islikes,
      List<Gallery> gallery,
      int allComments,
      List<dynamic> comment,
      String photoProfile,
      int uidProfile) {
    final size = MediaQuery.of(context).size;
    var heightDimension = size.width - 30;
    double _opacity = 0;
    var commentary = comment.length == 0 ? '' : comment[0]['commentary'];
    var name = comment.length == 0 ? '' : comment[0]['user'];

    return Padding(
        padding: EdgeInsets.only(bottom: 20.0),
        child: SafeArea(
          child: Padding(
              padding: EdgeInsets.only(top: 15, left: 15, right: 15),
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
                          GestureDetector(
                            onTap: () {
                              if (widget.uid != widget.uidProfile) {
                                fetchUser(widget.uid);
                                Future.delayed(
                                    const Duration(milliseconds: 1000), () {
                                  if (userModel.name != null) {
                                    Navigator.pushNamed(context, '/rview',
                                        arguments: FarmArguments(
                                            widget.uid, userModel));
                                  }
                                });
                              }
                            },
                            child: Column(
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
                          ),
                        ],
                      ),
                      GestureDetector(
                        child: Icon(Icons.more_vert, size: 30),
                        onTap: () {
                          _sharedBottomSheet(
                              context, description, nameUser, anid, uid);
                        },
                      )
                    ],
                  ),
                  SizedBox(height: 12.0),
                  Stack(
                    children: [
                      Container(
                          width: size.width,
                          height: heightDimension,
                          child: GestureDetector(
                            child: gallery[0].type == 'video'
                                ? VideoPost(video: gallery[0].name)
                                : GalleyPost(
                                    gallery: gallery), //Print Image or Video
                            onDoubleTap: () async {
                              islikes = !islikes;
                              saveLike(islikes, anid);
                            },
                          )),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      GestureDetector(
                        child: Row(
                          children: [
                            islikes == true
                                ? Icon(Icons.favorite_outlined,
                                    color: Colors.pinkAccent[400], size: 22)
                                : Icon(Icons.favorite_border_outlined,
                                    color: Colors.black, size: 22),
                            SizedBox(width: 4.0),
                            Text(likes == 0 ? '' : '$likes',
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(width: 3.0),
                            Text('me gusta',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.black)),
                          ],
                        ),
                        onTap: () async {
                          islikes = !islikes;
                          saveLike(islikes, anid);
                        },
                      ),
                      SizedBox(width: 25.0),
                      GestureDetector(
                        child: Row(
                          children: [
                            FaIcon(FontAwesomeIcons.comment,
                                color: Colors.black, size: 18),
                            SizedBox(width: 5.0),
                            Text(allComments == 0 ? '' : '$allComments',
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(width: 3.0),
                            Text('comentarios',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.black)),
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CommentsPage(
                                    anid: anid,
                                    uidProfile: uidProfile,
                                    photoProfile: photoProfile)),
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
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
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold)),
                                  TextSpan(text: ' '),
                                  TextSpan(
                                    text: '$description',
                                    style: TextStyle(fontSize: 14),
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
                                    style: TextStyle(color: Colors.grey[700])),
                                onTap: () => setState(
                                    () => false)) //widget.isExpanded = true
                      ]),
                  allComments > 0 ? SizedBox(height: 6) : SizedBox(height: 0),
                  allComments > 0
                      ? ConstrainedBox(
                          constraints: BoxConstraints(maxHeight: 51.5),
                          child: new RichText(
                            text: TextSpan(
                              style: DefaultTextStyle.of(context).style,
                              children: <TextSpan>[
                                TextSpan(
                                    text: '$name',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold)),
                                TextSpan(text: ' '),
                                TextSpan(
                                  text: '$commentary',
                                  style: TextStyle(
                                      fontSize: 14,
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                            softWrap: true,
                            overflow: TextOverflow.fade,
                          ))
                      : SizedBox(height: 0),
                  allComments > 0 ? SizedBox(height: 6) : SizedBox(height: 0),
                  GestureDetector(
                    child: allComments > 0
                        ? Text(
                            'Ver los $allComments comentarios',
                            style: TextStyle(color: Colors.grey[600]),
                          )
                        : SizedBox(height: 0),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CommentsPage(
                                anid: anid,
                                uidProfile: uidProfile,
                                photoProfile: photoProfile)),
                      );
                    },
                  ),
                  SizedBox(height: 10),
                  GestureDetector(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 12.0,
                              backgroundImage: NetworkImage(photoProfile),
                              backgroundColor: Colors.grey,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Agregar un comentario...',
                              style: TextStyle(color: Colors.grey[600]),
                            )
                          ],
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CommentsPage(
                                anid: anid,
                                uidProfile: uidProfile,
                                photoProfile: photoProfile)),
                      );
                    },
                  ),
                ],
              )),
        ));
  }
}

class VideoPost extends StatefulWidget {
  VideoPost({Key? key, required this.video}) : super(key: key);

  final String video;

  @override
  State<VideoPost> createState() => _VideoPostState(video: video);
}

class _VideoPostState extends State<VideoPost> {
  _VideoPostState({required this.video});

  final String video;
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;

  void initState() {
    super.initState();
    initializePlayer(video);
    /*_videoPlayerController = VideoPlayerController.network(video);
    _videoPlayerController!.initialize().then((_) {
      _chewieController = ChewieController(videoPlayerController: _videoPlayerController!);
    });*/
  }

  Future initializePlayer(url) async {
    _videoPlayerController = VideoPlayerController.network(url!);
    await Future.wait([_videoPlayerController!.initialize()]);

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: false,
      looping: false,
      showOptions: false,
      allowPlaybackSpeedChanging: false,
    );
    setState(() {});
  }

  void dispose() {
    super.dispose();
    _videoPlayerController!.dispose();

    try {
      _chewieController!.dispose();
    } catch (e) {
      Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _chewieController != null && _videoPlayerController != null
        ? Container(
            child: Chewie(controller: _chewieController!),
          )
        : const Center(
            child: CircularProgressIndicator(),
          );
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
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: gallery.length,
      itemBuilder: (context, index) {
        return buildImage(
          context,
          "${gallery[index].name}",
          "${gallery[index].type}",
        );
      },
    );
  }

  Widget buildImage(BuildContext context, String name, String type) {
    final size = MediaQuery.of(context).size;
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
                  showOverlay(context, '$name', '$type');
                }
              },
              onInteractionUpdate: (details) {
                if (entry == null) return;

                this.scale = details.scale;
                entry!.markNeedsBuild();
              },
              onInteractionEnd: (details) {
                if (details.pointerCount != 1) return;
              },
              child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: CachedNetworkImage(
                        imageUrl: '$name',
                        fit: BoxFit.cover,
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) =>
                                CircularProgressIndicator(
                                    value: downloadProgress.progress),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      )
                      /*Image.network(
                        '$name',
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          
                          return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                          /*return Container(
                            width: size.width,
                            height: size.height,
                            color: Colors.grey[350],
                          );*/
                        },
                      )*/
                      )),
            ));
  }

  @override
  void dispose() {
    controller.dispose();
    animationController.dispose();
    super.dispose();
  }

  void showOverlay(BuildContext context, String image, String type) {
    final renderBox = context.findRenderObject()! as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = MediaQuery.of(context).size;

    entry = OverlayEntry(builder: (context) {
      final double opacity = ((scale - 1) / (maxScale - 2)).clamp(0.18, 0.8);

      return GestureDetector(
        onTap: () => resetAnimation(),
        child: Stack(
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
                child: buildImage(context, image, type)),
          ],
        ),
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
