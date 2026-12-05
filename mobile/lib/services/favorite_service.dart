import 'package:flutter/foundation.dart' show kIsWeb;

import '../core/di/service_locator.dart';
import '../data/local_store.dart';
import '../features/favorites/data/repositories/favorite_db.dart';

abstract class FavoriteService {
  Set<String> idsFor(String userId);
  Future<bool> toggle(String userId, String providerId);
}

class LocalFavoriteService implements FavoriteService {
  LocalFavoriteService(this._store, {FavoriteDB? db})
      : _db = db ?? (getIt.isRegistered<FavoriteDB>() ? getIt<FavoriteDB>() : FavoriteDB.instance) {
    if (kIsWeb) {
      for (final j in _store.readList(StoreKeys.favorites)) {
        _byUser.putIfAbsent(j['userId'] as String, () => <String>{}).add(j['providerId'] as String);
      }
    }
  }

  final LocalStore _store;
  final FavoriteDB _db;
  final _byUser = <String, Set<String>>{};

  Future<void> init() async {
    if (kIsWeb) return;
    _byUser.clear();
    final rows = await _db.getAllFavorites();
    for (final row in rows) {
      _byUser.putIfAbsent(row.userId, () => <String>{}).add(row.providerId);
    }
  }

  @override
  Set<String> idsFor(String userId) => Set.unmodifiable(_byUser[userId] ?? const <String>{});

  /// Returns true if the provider is now a favourite.
  @override
  Future<bool> toggle(String userId, String providerId) async {
    final set = _byUser.putIfAbsent(userId, () => <String>{});
    final added = set.add(providerId);
    if (!added) set.remove(providerId);

    if (kIsWeb) {
      await _store.writeList(StoreKeys.favorites, [
        for (final e in _byUser.entries)
          for (final p in e.value) {'userId': e.key, 'providerId': p},
      ]);
    } else if (added) {
      await _db.addFavorite(userId, providerId);
    } else {
      await _db.removeFavorite(userId, providerId);
    }
    return added;
  }
}
