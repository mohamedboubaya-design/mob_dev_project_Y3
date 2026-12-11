import 'package:equatable/equatable.dart';

class FavoritesState extends Equatable {
  const FavoritesState(this.revision);
  final int revision;
  @override
  List<Object?> get props => [revision];
}
