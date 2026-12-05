import '../../../../core/database/db_base_table.dart';

class FavoriteEntry {
  const FavoriteEntry({
    required this.id,
    required this.userId,
    required this.providerId,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final String providerId;
  final DateTime createdAt;
}

class FavoriteDB extends DBBaseTable {
  FavoriteDB._internal();
  static final FavoriteDB _instance = FavoriteDB._internal();
  factory FavoriteDB() => _instance;
  static FavoriteDB get instance => _instance;

  @override
  String get tableName => 'favorites';

  static const String sqlTable = '''
    CREATE TABLE IF NOT EXISTS favorites (
      id TEXT PRIMARY KEY,
      user_id TEXT NOT NULL,
      provider_id TEXT NOT NULL,
      created_at TEXT NOT NULL
    )
  ''';

  static String recordId(String userId, String providerId) =>
      '$userId::$providerId';

  Map<String, dynamic> toDbMap(FavoriteEntry entry) => {
    'id': entry.id,
    'user_id': entry.userId,
    'provider_id': entry.providerId,
    'created_at': entry.createdAt.toIso8601String(),
  };

  FavoriteEntry fromDbMap(Map<String, dynamic> map) => FavoriteEntry(
    id: map['id'] as String,
    userId: map['user_id'] as String,
    providerId: map['provider_id'] as String,
    createdAt: DateTime.parse(map['created_at'] as String),
  );

  Future<List<FavoriteEntry>> getAllFavorites() async {
    final rows = await getRecords(orderBy: 'created_at DESC');
    return [for (final row in rows) fromDbMap(row)];
  }

  Future<Set<String>> getProviderIdsForUser(String userId) async {
    final rows = await getRecords(
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    return {for (final row in rows) row['provider_id'] as String};
  }

  Future<bool> addFavorite(String userId, String providerId) => insertRecord(
    toDbMap(
      FavoriteEntry(
        id: recordId(userId, providerId),
        userId: userId,
        providerId: providerId,
        createdAt: DateTime.now(),
      ),
    ),
  );

  Future<bool> removeFavorite(String userId, String providerId) =>
      deleteRecord(recordId(userId, providerId));
}
