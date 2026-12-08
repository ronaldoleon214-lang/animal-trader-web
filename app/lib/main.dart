import 'package:at_animal_trader/services/push_notification_services.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import 'package:at_animal_trader/src/routes/route.dart';
import 'package:at_animal_trader/src/bloc/provider.dart';

Future<void> main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await PushNotificationsService.initializeApp();

  runApp(MyApp());

}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>{
  
  final GlobalKey<NavigatorState> navigatorKey = new GlobalKey<NavigatorState>();
  final GlobalKey<ScaffoldMessengerState> messengerKey = new GlobalKey<ScaffoldMessengerState>();

  @override
  void initState(){
    super.initState();

    PushNotificationsService.messageStream.listen((message) {
      //print('MyApp: $message');
      final snackBar = notificationMessage(message['body'], message['type'], message['url']);  //SnackBar(content: Text(message));
      messengerKey.currentState?.showSnackBar(snackBar);

    });
  }
  
  SnackBar notificationMessage(String text, String type, String url){
    return SnackBar(
      content: Text('$text'),
      action: SnackBarAction(
        label: 'Ver',
        onPressed: () {
            if(type == 'COMPRA' || type == 'VENTA')
              navigatorKey.currentState?.pushNamed('/onsale');
            else if(type == 'POST') navigatorKey.currentState?.pushNamed('/');
            else navigatorKey.currentState?.pushNamed(url);
        },
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Provider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: 'RobotoCondensed'),
        navigatorKey: navigatorKey,
        scaffoldMessengerKey: messengerKey,
        title: 'Animal Trader',
        builder: (context, child) {
          if (!kIsWeb || child == null) return child ?? const SizedBox.shrink();
          return Container(
            color: const Color.fromRGBO(22, 22, 26, 1),
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: ClipRect(child: child),
            ),
          );
        },
        initialRoute: '/checkauth',
        routes: getApplicationRoutes(),
      ),
    );
  }

}
