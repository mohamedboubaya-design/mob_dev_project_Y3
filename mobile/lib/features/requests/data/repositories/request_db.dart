import '../../../../core/database/db_base_table.dart';
import '../../../../core/database/db_helper.dart';
import '../../../../data/models.dart';

class RequestDB extends DBBaseTable {
  RequestDB._internal();
  static final RequestDB _instance = RequestDB._internal();
  factory RequestDB() => _instance;
  static RequestDB get instance => _instance;

  @override
  String get tableName => 'requests';

  static const String sqlTable = '''
    CREATE TABLE IF NOT EXISTS requests (
      id TEXT PRIMARY KEY,
      client_id TEXT NOT NULL,
      client_name TEXT NOT NULL,
      client_phone TEXT NOT NULL,
      provider_id TEXT NOT NULL,
      service TEXT NOT NULL,
      description TEXT NOT NULL,
      address TEXT NOT NULL,
      latitude REAL,
      longitude REAL,
      scheduled_at TEXT NOT NULL,
      created_at TEXT NOT NULL,
      photo TEXT,
      status TEXT NOT NULL,
      cancelled_by TEXT,
      reviewed INTEGER NOT NULL DEFAULT 0,
      is_synced INTEGER NOT NULL DEFAULT 1
    )
  ''';

  Map<String, dynamic> toDbMap(ServiceRequest request) => {
    'id': request.id,
    'client_id': request.clientId,
    'client_name': request.clientName,
    'client_phone': request.clientPhone,
    'provider_id': request.providerId,
    'service': request.service,
    'description': request.description,
    'address': request.address,
    'latitude': request.latitude,
    'longitude': request.longitude,
    'scheduled_at': request.scheduledAt.toIso8601String(),
    'created_at': request.createdAt.toIso8601String(),
    'photo': request.photo,
    'status': request.status.name,
    'cancelled_by': request.cancelledBy?.name,
    'reviewed': request.reviewed ? 1 : 0,
    'is_synced': request.isSynced ? 1 : 0,
  };

  ServiceRequest fromDbMap(Map<String, dynamic> map) {
    final cancelledByName = map['cancelled_by'] as String?;
    return ServiceRequest(
      id: map['id'] as String,
      clientId: map['client_id'] as String,
      clientName: map['client_name'] as String,
      clientPhone: map['client_phone'] as String,
      providerId: map['provider_id'] as String,
      service: map['service'] as String,
      description: map['description'] as String,
      address: map['address'] as String,
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      scheduledAt: DateTime.parse(map['scheduled_at'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      photo: map['photo'] as String?,
      status: RequestStatus.byName(map['status'] as String),
      cancelledBy: cancelledByName == null
          ? null
          : CancelledBy.values.byName(cancelledByName),
      reviewed: (map['reviewed'] as int? ?? 0) == 1,
      isSynced: (map['is_synced'] as int? ?? 1) == 1,
    );
  }

  Future<List<ServiceRequest>> getAllRequests() async {
    final rows = await getRecords(orderBy: 'created_at DESC');
    return [for (final row in rows) fromDbMap(row)];
  }

  Future<ServiceRequest?> getRequestById(String id) async {
    final row = await getRecordById(id);
    return row == null ? null : fromDbMap(row);
  }

  Future<bool> insertRequest(ServiceRequest request) =>
      insertRecord(toDbMap(request));

  Future<bool> updateRequest(ServiceRequest request) =>
      updateRecord(request.id, toDbMap(request));

  Future<bool> insertRequests(List<ServiceRequest> requests) =>
      insertBatch([for (final request in requests) toDbMap(request)]);

  Future<List<Map<String, dynamic>>> getUnsyncedRequests() => getRecords(
    where: 'is_synced = ?',
    whereArgs: [0],
    orderBy: 'created_at ASC',
  );

  Future<int> markAsSynced(String id) async {
    final db = await DBHelper.getDatabase();
    return db.update(
      tableName,
      {'is_synced': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
