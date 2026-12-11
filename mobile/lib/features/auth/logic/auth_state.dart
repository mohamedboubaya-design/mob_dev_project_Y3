import 'package:equatable/equatable.dart';

import '../../../data/models.dart';

class AuthState extends Equatable {
  const AuthState({this.user, this.onboarded = false, this.revision = 0});
  final AppUser? user;
  final bool onboarded;
  final int revision;
  AuthState copyWith({
    AppUser? user,
    bool clearUser = false,
    bool? onboarded,
    int? revision,
  }) => AuthState(
    user: clearUser ? null : user ?? this.user,
    onboarded: onboarded ?? this.onboarded,
    revision: revision ?? this.revision,
  );
  @override
  List<Object?> get props => [user?.id, onboarded, revision];
}
