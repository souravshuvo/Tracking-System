import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../network/network.dart';
import 'firebase_options.dart';

class FCM {
  static Init() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Message data: ${message.data}');
      if (message.notification != null) {
        print(
            'Message also contained a notification: ${message.notification.title}');
      }
      //  show local notification
    });
  }

  static InitUser() async {
    FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
      send_token(fcmToken);
    }).onError((err) {
      print("fcm token error ${err}");
    });
  }

  static Future<void> firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("Handling a background message: ${message.messageId}");
  }

  static send_token(String fcmToken) async {
    var data = {
      'fcm_token': fcmToken,
    };
    await Network().postData(data, 'update-fcm-token');
  }
}
