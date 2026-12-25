import '../../../../data/models.dart';
import 'request_db.dart';

/// Lecture 7 repository interface for service requests.
abstract class AbstractRequestRepository {
  Future<List<ServiceRequest>> getAllRequests();
  Future<ServiceRequest?> getRequestById(String id);
  Future<bool> insertRequest(ServiceRequest request);
  Future<bool> updateRequest(ServiceRequest request);
  Future<bool> insertRequests(List<ServiceRequest> requests);
  Future<List<Map<String, dynamic>>> getUnsyncedRequests();
  Future<int> markAsSynced(String id);
}

/// Local SQLite implementation wrapping [RequestDB].
class LocalRequestRepository implements AbstractRequestRepository {
  LocalRequestRepository({RequestDB? db}) : _db = db ?? RequestDB.instance;

  final RequestDB _db;

  @override
  Future<List<ServiceRequest>> getAllRequests() => _db.getAllRequests();

  @override
  Future<ServiceRequest?> getRequestById(String id) => _db.getRequestById(id);

  @override
  Future<bool> insertRequest(ServiceRequest request) =>
      _db.insertRequest(request);

  @override
  Future<bool> updateRequest(ServiceRequest request) =>
      _db.updateRequest(request);

  @override
  Future<bool> insertRequests(List<ServiceRequest> requests) =>
      _db.insertRequests(requests);

  @override
  Future<List<Map<String, dynamic>>> getUnsyncedRequests() =>
      _db.getUnsyncedRequests();

  @override
  Future<int> markAsSynced(String id) => _db.markAsSynced(id);
}
