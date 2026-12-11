import 'package:equatable/equatable.dart';

class ReviewsState extends Equatable {
  const ReviewsState(this.revision);
  final int revision;
  @override
  List<Object?> get props => [revision];
}
