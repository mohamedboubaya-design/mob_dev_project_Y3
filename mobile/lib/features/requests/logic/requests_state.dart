import 'package:equatable/equatable.dart';

class RequestsState extends Equatable {
  const RequestsState(this.revision);
  final int revision;
  @override
  List<Object?> get props => [revision];
}
