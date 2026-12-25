import 'favorite_db.dart';

/// Lecture 7 repository interface for favorites.
abstract class AbstractFavoriteRepository {
  Future<List<FavoriteEntry>> getAllFavorites();
  Future<Set<String>> getProviderIdsForUser(String userId);
  Future<bool> addFavorite(String userId, String providerId);
  Future<bool> removeFavorite(String userId, String providerId);
}

/// Local SQLite implementation wrapping [FavoriteDB].
class LocalFavoriteRepository implements AbstractFavoriteRepository {
  LocalFavoriteRepository({FavoriteDB? db}) : _db = db ?? FavoriteDB.instance;

  final FavoriteDB _db;

  @override
  Future<List<FavoriteEntry>> getAllFavorites() => _db.getAllFavorites();

  @override
  Future<Set<String>> getProviderIdsForUser(String userId) =>
      _db.getProviderIdsForUser(userId);

  @override
  Future<bool> addFavorite(String userId, String providerId) =>
      _db.addFavorite(userId, providerId);

  @override
  Future<bool> removeFavorite(String userId, String providerId) =>
      _db.removeFavorite(userId, providerId);
}
