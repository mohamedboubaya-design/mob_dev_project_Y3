import 'package:equatable/equatable.dart';

class LocaleState extends Equatable {
  const LocaleState({
    required this.locale,
    required this.notificationsEnabled,
    this.revision = 0,
  });
  final String locale;
  final bool notificationsEnabled;
  final int revision;
  @override
  List<Object?> get props => [locale, notificationsEnabled, revision];
}
