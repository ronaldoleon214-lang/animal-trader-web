// SHA -1 EF:76:17:87:43:E8:CF:9B:89:35:31:F7:F1:E6:91:B2:76:4A:65:25

import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationsService {

  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static String? token;
  static StreamController<Map<String, dynamic>> _messageStream = new StreamController.broadcast();
  static Stream<Map<String, dynamic>>  get messageStream => _messageStream.stream;

  static Future _backgroundHandler( RemoteMessage message ) async {
   // print( 'onBackground Handler ${ message.messageId}' );
   //_messageStream.add( message.data['type'] ?? 'Sin datos' );

    _messageStream.add( {
      'title' : message.notification?.title ?? 'Sin información', 
      'body' : message.notification?.body ?? 'Sin información', 
      'type' : message.data['type'] ?? 'Publicación',
      'url' : message.data['url'] ?? '/',
    });
  }
  
  static Future _onMessageHandler( RemoteMessage message ) async {
    //print( 'onMessageHandler Handler ${ message.messageId}' );
    //_messageStream.add( message.data['type'] ?? 'Sin datos' );
    
    _messageStream.add( {
      'title' : message.notification?.title ?? 'Sin información', 
      'body' : message.notification?.body ?? 'Sin información', 
      'type' : message.data['type'] ?? 'Publicación',
      'url' : message.data['url'] ?? '/',
    });
  }
  
  static Future _onMessageOpenApp( RemoteMessage message ) async {
    //print( 'onMessageOpenApp Handler ${ message.messageId}' );
    //_messageStream.add( message.data['type'] ?? 'Sin datos' );

    _messageStream.add( {
      'title' : message.notification?.title ?? 'Sin información', 
      'body' : message.notification?.body ?? 'Sin información', 
      'type' : message.data['type'] ?? 'Publicación',
      'url' : message.data['url'] ?? '/',
    });
  }

  static Future initializeApp() async{
    if (kIsWeb) return;

    // push notifications
    await Firebase.initializeApp();
    token = await messaging.getToken();
    //print(token);

    // Handlers
    FirebaseMessaging.onBackgroundMessage( _backgroundHandler );
    FirebaseMessaging.onMessage.listen( _onMessageHandler );
    FirebaseMessaging.onMessageOpenedApp.listen( _onMessageOpenApp );

  }

  static closeStream(){
    _messageStream.close();
  }

}