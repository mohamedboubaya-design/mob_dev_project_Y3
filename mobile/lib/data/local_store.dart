import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Lightweight preferences wrapper.
///
/// On non-web platforms (`!kIsWeb`), SharedPreferences stores only small flags
/// (`onboarded`, `session_user_id`, `seeded_v1`, `locale`,
/// `notifications_enabled`, and the FCM token), while collections live in SQLite (`fixy.db`).
/// Web (`kIsWeb`) falls back to JSON lists here.
class LocalStore {
  LocalStore(this._prefs);
  final SharedPreferences _prefs;

  static Future<LocalStore> open() async =>
      LocalStore(await SharedPreferences.getInstance());

  bool hasKey(String key) => _prefs.containsKey(key);

  List<Map<String, dynamic>> readList(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return [];
    return [
      for (final e in jsonDecode(raw) as List)
        Map<String, dynamic>.from(e as Map),
    ];
  }

  Future<void> writeList(String key, List<Map<String, dynamic>> items) =>
      _prefs.setString(key, jsonEncode(items));

  String? readString(String key) => _prefs.getString(key);

  Future<void> writeString(String key, String? value) =>
      value == null ? _prefs.remove(key) : _prefs.setString(key, value);

  bool readBool(String key, {bool defaultValue = false}) =>
      _prefs.getBool(key) ?? defaultValue;

  Future<void> writeBool(String key, bool value) => _prefs.setBool(key, value);

  String get locale => _prefs.getString(StoreKeys.locale) ?? 'fr';

  Future<void> writeLocale(String value) =>
      _prefs.setString(StoreKeys.locale, value);

  String? get fcmToken => _prefs.getString(StoreKeys.fcmToken);

  Future<void> writeFcmToken(String value) =>
      _prefs.setString(StoreKeys.fcmToken, value);

  bool get notificationsEnabled =>
      _prefs.getBool(StoreKeys.notificationsEnabled) ?? true;

  Future<void> writeNotificationsEnabled(bool value) =>
      _prefs.setBool(StoreKeys.notificationsEnabled, value);

  Future<void> remove(String key) => _prefs.remove(key);

  Future<void> clearLegacyCollections() async {
    for (final key in StoreKeys.legacyCollectionKeys) {
      if (_prefs.containsKey(key)) {
        await _prefs.remove(key);
      }
    }
  }

  Future<void> clear() => _prefs.clear();
}

/// Keys, in one place.
abstract final class StoreKeys {
  // Lightweight preference flags kept in SharedPreferences.
  static const onboarded = 'onboarded';
  static const session = 'session_user_id';
  static const seeded = 'seeded_v1';
  static const locale = 'locale';
  static const notificationsEnabled = 'notifications_enabled';
  static const fcmToken = 'fcm_token';

  // Web-only fallback collection keys (kIsWeb) and legacy migration cleanup.
  static const users = 'users';
  static const providers = 'providers';
  static const requests = 'requests';
  static const reviews = 'reviews';
  static const favorites = 'favorites';

  static const legacyCollectionKeys = [
    users,
    providers,
    requests,
    reviews,
    favorites,
  ];
}
