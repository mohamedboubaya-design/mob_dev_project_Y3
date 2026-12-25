import '../../../../data/models.dart';
import 'provider_db.dart';

/// Lecture 7 repository interface for providers.
abstract class AbstractProviderRepository {
  Future<List<Provider>> getAllProviders();
  Future<Provider?> getProviderById(String id);
  Future<bool> insertProvider(Provider provider);
  Future<bool> updateProvider(Provider provider);
  Future<bool> insertProviders(List<Provider> providers);
}

/// Local SQLite implementation wrapping [ProviderDB].
class LocalProviderRepository implements AbstractProviderRepository {
  LocalProviderRepository({ProviderDB? db}) : _db = db ?? ProviderDB.instance;

  final ProviderDB _db;

  @override
  Future<List<Provider>> getAllProviders() => _db.getAllProviders();

  @override
  Future<Provider?> getProviderById(String id) => _db.getProviderById(id);

  @override
  Future<bool> insertProvider(Provider provider) =>
      _db.insertProvider(provider);

  @override
  Future<bool> updateProvider(Provider provider) =>
      _db.updateProvider(provider);

  @override
  Future<bool> insertProviders(List<Provider> providers) =>
      _db.insertProviders(providers);
}
