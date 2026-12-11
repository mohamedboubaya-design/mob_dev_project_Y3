import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models.dart';
import '../../../services/review_service.dart';
import '../../auth/logic/auth_cubit.dart';
import '../../requests/logic/requests_cubit.dart';
import 'reviews_state.dart';

class ReviewsCubit extends Cubit<ReviewsState> {
  ReviewsCubit(this._service, this._auth, this._requests)
    : super(const ReviewsState(0));
  final ReviewService _service;
  final AuthCubit _auth;
  final RequestsCubit _requests;
  List<Review> forProvider(String id) => _service.forProvider(id);
  RatingSummary rating(String id) => _service.summary(id);
  Future<void> addReview(
    ServiceRequest request,
    int stars,
    String comment,
  ) async {
    await _service.add(
      request: request,
      author: _auth.user!,
      stars: stars,
      comment: comment,
    );
    await _requests.markReviewed(request.id);
    emit(ReviewsState(state.revision + 1));
  }
}
