import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/local_store.dart';
import '../../../data/models.dart';
import '../../../services/auth_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._service, this._store)
    : super(
        AuthState(
          user: _service.currentUser,
          onboarded: _store.readBool(StoreKeys.onboarded),
        ),
      );
  final AuthService _service;
  final LocalStore _store;
  void Function()? onLogout;
  AppUser? get user => _service.currentUser;
  bool get onboarded => state.onboarded;
  AppUser? byId(String id) => _service.byId(id);
  Future<T> _run<T>(Future<T> Function() work) async {
    final value = await work();
    emit(
      state.copyWith(user: _service.currentUser, revision: state.revision + 1),
    );
    return value;
  }

  Future<void> finishOnboarding() async {
    await _store.writeBool(StoreKeys.onboarded, true);
    emit(state.copyWith(onboarded: true, revision: state.revision + 1));
  }

  Future<AppUser> register({
    required String name,
    required String phone,
    String? email,
    required String password,
  }) => _run(
    () => _service.register(
      name: name,
      phone: phone,
      email: email,
      password: password,
    ),
  );
  Future<AppUser> login(String identifier, String password) =>
      _run(() => _service.login(identifier: identifier, password: password));
  Future<void> chooseRole(Role role) => _run(() => _service.chooseRole(role));
  Future<void> updateUser(AppUser user) => _run(() => _service.update(user));
  Future<void> logout() async {
    await _run(_service.logout);
    onLogout?.call();
  }
}
