import 'dart:convert';

import '../../../../core/database/db_base_table.dart';
import '../../../../data/models.dart';

class UserDB extends DBBaseTable {
  UserDB._internal();
  static final UserDB _instance = UserDB._internal();
  factory UserDB() => _instance;
  static UserDB get instance => _instance;

  @override
  String get tableName => 'users';

  static const String sqlTable = '''
    CREATE TABLE IF NOT EXISTS users (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      phone TEXT NOT NULL,
      email TEXT,
      password_hash TEXT NOT NULL,
      role TEXT,
      addresses_json TEXT NOT NULL DEFAULT '[]',
      notify_requests INTEGER NOT NULL DEFAULT 1,
      notify_promos INTEGER NOT NULL DEFAULT 0
    )
  ''';

  Map<String, dynamic> toDbMap(AppUser user) => {
    'id': user.id,
    'name': user.name,
    'phone': user.phone,
    'email': user.email,
    'password_hash': user.passwordHash,
    'role': user.role?.name,
    'addresses_json': jsonEncode([for (final a in user.addresses) a.toJson()]),
    'notify_requests': user.notifyRequests ? 1 : 0,
    'notify_promos': user.notifyPromos ? 1 : 0,
  };

  AppUser fromDbMap(Map<String, dynamic> map) {
    final rawAddresses = map['addresses_json'] as String?;
    final parsedAddresses = rawAddresses == null || rawAddresses.isEmpty
        ? const <dynamic>[]
        : jsonDecode(rawAddresses) as List<dynamic>;

    final roleName = map['role'] as String?;
    return AppUser(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
      email: map['email'] as String?,
      passwordHash: map['password_hash'] as String,
      role: roleName == null ? null : Role.values.byName(roleName),
      addresses: [
        for (final item in parsedAddresses)
          SavedAddress.fromJson(Map<String, dynamic>.from(item as Map)),
      ],
      notifyRequests: (map['notify_requests'] as int? ?? 1) == 1,
      notifyPromos: (map['notify_promos'] as int? ?? 0) == 1,
    );
  }

  Future<List<AppUser>> getAllUsers() async {
    final rows = await getRecords();
    return [for (final row in rows) fromDbMap(row)];
  }

  Future<AppUser?> getUserById(String id) async {
    final row = await getRecordById(id);
    return row == null ? null : fromDbMap(row);
  }

  Future<bool> insertUser(AppUser user) => insertRecord(toDbMap(user));

  Future<bool> updateUser(AppUser user) => updateRecord(user.id, toDbMap(user));

  Future<bool> insertUsers(List<AppUser> users) =>
      insertBatch([for (final user in users) toDbMap(user)]);
}
