import '../../../../core/database/db_base_table.dart';
import '../../../../data/models.dart';

class ReviewDB extends DBBaseTable {
  ReviewDB._internal();
  static final ReviewDB _instance = ReviewDB._internal();
  factory ReviewDB() => _instance;
  static ReviewDB get instance => _instance;

  @override
  String get tableName => 'reviews';

  static const String sqlTable = '''
    CREATE TABLE IF NOT EXISTS reviews (
      id TEXT PRIMARY KEY,
      provider_id TEXT NOT NULL,
      request_id TEXT,
      author_id TEXT,
      author_name TEXT NOT NULL,
      stars INTEGER NOT NULL,
      comment TEXT NOT NULL DEFAULT '',
      created_at TEXT NOT NULL
    )
  ''';

  Map<String, dynamic> toDbMap(Review review) => {
    'id': review.id,
    'provider_id': review.providerId,
    'request_id': review.requestId,
    'author_id': review.authorId,
    'author_name': review.authorName,
    'stars': review.stars,
    'comment': review.comment,
    'created_at': review.createdAt.toIso8601String(),
  };

  Review fromDbMap(Map<String, dynamic> map) => Review(
    id: map['id'] as String,
    providerId: map['provider_id'] as String,
    requestId: map['request_id'] as String?,
    authorId: map['author_id'] as String?,
    authorName: map['author_name'] as String,
    stars: map['stars'] as int,
    comment: map['comment'] as String? ?? '',
    createdAt: DateTime.parse(map['created_at'] as String),
  );

  Future<List<Review>> getAllReviews() async {
    final rows = await getRecords(orderBy: 'created_at DESC');
    return [for (final row in rows) fromDbMap(row)];
  }

  Future<Review?> getReviewById(String id) async {
    final row = await getRecordById(id);
    return row == null ? null : fromDbMap(row);
  }

  Future<List<Review>> getReviewsForProvider(String providerId) async {
    final rows = await getRecords(
      where: 'provider_id = ?',
      whereArgs: [providerId],
      orderBy: 'created_at DESC',
    );
    return [for (final row in rows) fromDbMap(row)];
  }

  Future<bool> insertReview(Review review) => insertRecord(toDbMap(review));

  Future<bool> updateReview(Review review) =>
      updateRecord(review.id, toDbMap(review));

  Future<bool> insertReviews(List<Review> reviews) =>
      insertBatch([for (final review in reviews) toDbMap(review)]);
}
