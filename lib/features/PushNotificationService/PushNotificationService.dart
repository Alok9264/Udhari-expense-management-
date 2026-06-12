import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationService {
  final _messaging = FirebaseMessaging.instance;

  Future<void> init() async {
    var token = await _messaging.getToken();
    log("Notification serivces: $token");
  }
}