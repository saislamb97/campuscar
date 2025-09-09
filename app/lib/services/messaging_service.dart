import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'functions_service.dart';
import 'firebase_providers.dart';

@pragma('vm:entry-point')
Future<void> _onBackgroundMessage(RemoteMessage m) async {
  // If you see issues here, initialize Firebase:
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint('FCM bg: ${m.messageId} ${m.notification?.title}');
}

class MessagingService {
  static final _fcm = FirebaseMessaging.instance;

  static Future<void> ensureInitialized() async {
    // Background handler must be a top-level function
    FirebaseMessaging.onBackgroundMessage(_onBackgroundMessage);

    final settings = await _fcm.requestPermission();
    debugPrint('FCM permission: ${settings.authorizationStatus}');

    // iOS: foreground presentation options
    await _fcm.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Register current token (if signed in)
    final token = await _fcm.getToken();
    if (token != null && auth.currentUser != null) {
      await FunctionsService(fns).registerDeviceToken(
        token,
        platform: Platform.isIOS ? 'ios' : 'android',
      );
    }

    // Foreground messages
    FirebaseMessaging.onMessage.listen((m) {
      debugPrint('FCM in-app: ${m.notification?.title} - ${m.notification?.body}');
    });

    // 🔧 FIX: use the INSTANCE stream, not static
    _fcm.onTokenRefresh.listen((t) async {
      if (auth.currentUser != null) {
        await FunctionsService(fns).registerDeviceToken(
          t,
          platform: Platform.isIOS ? 'ios' : 'android',
        );
      }
    });
  }
}
