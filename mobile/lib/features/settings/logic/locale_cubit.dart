import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/local_store.dart';
import 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit(this._store)
    : super(
        LocaleState(
          locale: _supported.contains(_store.locale) ? _store.locale : 'fr',
          notificationsEnabled: _store.notificationsEnabled,
        ),
      );
  static const _supported = {'fr', 'ar', 'en'};
  final LocalStore _store;
  Future<void> setLocale(String value) async {
    final locale = _supported.contains(value) ? value : 'fr';
    await _store.writeLocale(locale);
    emit(
      LocaleState(
        locale: locale,
        notificationsEnabled: state.notificationsEnabled,
        revision: state.revision + 1,
      ),
    );
  }

  Future<void> setNotificationsEnabled(bool value) async {
    await _store.writeNotificationsEnabled(value);
    emit(
      LocaleState(
        locale: state.locale,
        notificationsEnabled: value,
        revision: state.revision + 1,
      ),
    );
  }
}
