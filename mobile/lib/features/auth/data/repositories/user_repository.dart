import '../../../../data/models.dart';
import 'user_db.dart';

/// Lecture 7 repository interface for users.
abstract class AbstractUserRepository {
  Future<List<AppUser>> getAllUsers();
  Future<AppUser?> getUserById(String id);
  Future<bool> insertUser(AppUser user);
  Future<bool> updateUser(AppUser user);
  Future<bool> insertUsers(List<AppUser> users);
}

/// Local SQLite implementation wrapping [UserDB].
class LocalUserRepository implements AbstractUserRepository {
  LocalUserRepository({UserDB? db}) : _db = db ?? UserDB.instance;

  final UserDB _db;

  @override
  Future<List<AppUser>> getAllUsers() => _db.getAllUsers();

  @override
  Future<AppUser?> getUserById(String id) => _db.getUserById(id);

  @override
  Future<bool> insertUser(AppUser user) => _db.insertUser(user);

  @override
  Future<bool> updateUser(AppUser user) => _db.updateUser(user);

  @override
  Future<bool> insertUsers(List<AppUser> users) => _db.insertUsers(users);
}
