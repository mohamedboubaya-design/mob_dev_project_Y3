import '../../../../data/models.dart';
import 'review_db.dart';

/// Lecture 7 repository interface for reviews.
abstract class AbstractReviewRepository {
  Future<List<Review>> getAllReviews();
  Future<Review?> getReviewById(String id);
  Future<List<Review>> getReviewsForProvider(String providerId);
  Future<bool> insertReview(Review review);
  Future<bool> updateReview(Review review);
  Future<bool> insertReviews(List<Review> reviews);
}

/// Local SQLite implementation wrapping [ReviewDB].
class LocalReviewRepository implements AbstractReviewRepository {
  LocalReviewRepository({ReviewDB? db}) : _db = db ?? ReviewDB.instance;

  final ReviewDB _db;

  @override
  Future<List<Review>> getAllReviews() => _db.getAllReviews();

  @override
  Future<Review?> getReviewById(String id) => _db.getReviewById(id);

  @override
  Future<List<Review>> getReviewsForProvider(String providerId) =>
      _db.getReviewsForProvider(providerId);

  @override
  Future<bool> insertReview(Review review) => _db.insertReview(review);

  @override
  Future<bool> updateReview(Review review) => _db.updateReview(review);

  @override
  Future<bool> insertReviews(List<Review> reviews) => _db.insertReviews(reviews);
}
