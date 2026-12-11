import 'package:equatable/equatable.dart';

import '../../../data/models.dart';

class ProvidersState extends Equatable {
  const ProvidersState({this.location, this.revision = 0});
  final SavedAddress? location;
  final int revision;
  @override
  List<Object?> get props => [location, revision];
}
