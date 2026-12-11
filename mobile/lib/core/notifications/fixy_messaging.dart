import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/local_store.dart';

/// Minimal client-side FCM setup for the Android demo.
///
/// Tokens are cached locally. Sending request lifecycle notifications still
/// needs a server integration; this service only receives test pushes.
class FixyMessaging {
  FixyMessaging._(this._messaging, this._store);

  static final messengerKey = GlobalKey<ScaffoldMessengerState>();
  static FixyMessaging? instance;

  final FirebaseMessaging _messaging;
  final LocalStore _store;

  static Future<FixyMessaging?> initialize(LocalStore store) async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return null;
    }

    try {
      await Firebase.initializeApp();
      FirebaseMessaging.onBackgroundMessage(_handleBackgroundMessage);
      final service = FixyMessaging._(FirebaseMessaging.instance, store);
      instance = service;
      FirebaseMessaging.onMessage.listen(service._showForegroundMessage);
      FirebaseMessaging.onMessageOpenedApp.listen(service._showOpenedMessage);
      service._messaging.onRegistered.listen(service._saveToken);
      return service;
    } on FirebaseException catch (error) {
      debugPrint('Fixy FCM is not configured: ${error.message}');
      return null;
    } on MissingPluginException catch (error) {
      debugPrint('Fixy FCM plugin unavailable: $error');
      return null;
    }
  }

  String? get savedToken => _store.fcmToken;

  /// Ask for OS permission, then cache this app installation's FCM token.
  Future<String?> enable() async {
    final permission = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    if (permission.authorizationStatus != AuthorizationStatus.authorized &&
        permission.authorizationStatus != AuthorizationStatus.provisional) {
      return null;
    }
    // Subscribe before registering: registration emits the installation ID.
    final registration = _messaging.onRegistered.first;
    await _messaging.register();
    final token = await registration.timeout(const Duration(seconds: 15));
    await _saveToken(token);
    return token;
  }

  Future<void> _saveToken(String token) async {
    await _store.writeFcmToken(token);
    if (kDebugMode) debugPrint('Fixy FCM installation ID: $token');
  }

  void _showForegroundMessage(RemoteMessage message) {
    final title = message.notification?.title ?? 'Fixy notification';
    final body = message.notification?.body ?? '';
    messengerKey.currentState?.showSnackBar(
      SnackBar(content: Text(body.isEmpty ? title : '$title\n$body')),
    );
  }

  void _showOpenedMessage(RemoteMessage message) {
    final title = message.notification?.title ?? 'Fixy notification';
    messengerKey.currentState?.showSnackBar(SnackBar(content: Text(title)));
  }
}

@pragma('vm:entry-point')
Future<void> _handleBackgroundMessage(RemoteMessage message) async {
  try {
    await Firebase.initializeApp();
  } on FirebaseException {
    // Background notification payloads are displayed by Android itself.
  }
  if (kDebugMode) {
    debugPrint('Fixy received background push: ${message.messageId}');
  }
}
