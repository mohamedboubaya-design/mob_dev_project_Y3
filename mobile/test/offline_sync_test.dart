import 'package:fixy/core/database/db_helper.dart';
import 'package:fixy/core/sync/offline_sync_service.dart';
import 'package:fixy/core/sync/remote_sync_gateway.dart';
import 'package:fixy/data/models.dart';
import 'package:fixy/features/requests/data/repositories/request_db.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class _FakeRemoteSyncGateway implements RemoteSyncGateway {
  _FakeRemoteSyncGateway(this._handler);

  final Future<bool> Function(Map<String, dynamic> requestMap) _handler;
  final List<String> pushedIds = [];

  @override
  Future<bool> pushRequest(Map<String, dynamic> requestMap) async {
    pushedIds.add(requestMap['id'] as String);
    return _handler(requestMap);
  }
}

ServiceRequest _makeRequest({
  required String id,
  required bool isSynced,
  String? photo,
}) {
  final now = DateTime.now().toUtc();
  return ServiceRequest(
    id: id,
    clientId: 'c1',
    clientName: 'Amine',
    clientPhone: '0550000001',
    providerId: 'p1',
    service: 'Fuite eau',
    description: 'Fuite sous levier de la cuisine urgente',
    address: 'Hydra, Alger Centre',
    latitude: 36.75,
    longitude: 3.05,
    scheduledAt: now.add(const Duration(days: 1)),
    createdAt: now,
    photo: photo,
    isSynced: isSynced,
  );
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    await DBHelper.openTestDatabase();
  });

  tearDown(() async {
    await DBHelper.closeDatabase();
  });

  test('inserting a request with is_synced = 0 is returned by getUnsyncedRequests', () async {
    final requestDb = RequestDB.instance;
    await requestDb.insertRequest(_makeRequest(id: 'r_offline_1', isSynced: false));
    await requestDb.insertRequest(_makeRequest(id: 'r_synced_1', isSynced: true));

    final unsynced = await requestDb.getUnsyncedRequests();
    expect(unsynced.length, 1);
    expect(unsynced.first['id'], 'r_offline_1');
    expect(unsynced.first['is_synced'], 0);
  });

  test('syncPendingRequests marks row is_synced = 1 when remote gateway succeeds', () async {
    final requestDb = RequestDB.instance;
    await requestDb.insertRequest(_makeRequest(id: 'r_ok_1', isSynced: false));

    final gateway = _FakeRemoteSyncGateway((_) async => true);
    final service = OfflineSyncService(
      requestDb: requestDb,
      remoteGateway: gateway,
    );

    final syncedCount = await service.syncPendingRequests();
    expect(syncedCount, 1);
    expect(gateway.pushedIds, ['r_ok_1']);

    final remaining = await requestDb.getUnsyncedRequests();
    expect(remaining, isEmpty);

    final stored = await requestDb.getRequestById('r_ok_1');
    expect(stored, isNotNull);
    expect(stored!.isSynced, isTrue);
  });

  test('syncPendingRequests keeps is_synced = 0 when remote gateway fails or throws', () async {
    final requestDb = RequestDB.instance;
    await requestDb.insertRequest(_makeRequest(id: 'r_fail_false', isSynced: false));
    await requestDb.insertRequest(_makeRequest(id: 'r_fail_throw', isSynced: false));
    await requestDb.insertRequest(_makeRequest(id: 'r_partial_ok', isSynced: false));

    final gateway = _FakeRemoteSyncGateway((row) async {
      final id = row['id'] as String;
      if (id == 'r_fail_false') return false;
      if (id == 'r_fail_throw') throw Exception('network timeout');
      return true;
    });
    final service = OfflineSyncService(
      requestDb: requestDb,
      remoteGateway: gateway,
    );

    final syncedCount = await service.syncPendingRequests();
    expect(syncedCount, 1);

    final remainingIds = (await requestDb.getUnsyncedRequests())
        .map((r) => r['id'] as String)
        .toSet();
    expect(remainingIds, {'r_fail_false', 'r_fail_throw'});
    expect((await requestDb.getRequestById('r_partial_ok'))!.isSynced, isTrue);
  });

  test('ApiRemoteSyncGateway.toBookingPayload filters non-HTTPS photos', () {
    final localPhotoMap = RequestDB.instance.toDbMap(
      _makeRequest(id: 'r_local_photo', isSynced: false, photo: 'data:image/jpeg;base64,abc'),
    );
    final payload1 = ApiRemoteSyncGateway.toBookingPayload(localPhotoMap);
    expect(payload1.containsKey('photo'), isFalse);
    expect(payload1['provider_id'], 'p1');

    final httpsPhotoMap = RequestDB.instance.toDbMap(
      _makeRequest(id: 'r_https_photo', isSynced: false, photo: 'https://cdn.fixy.dz/p.jpg'),
    );
    final payload2 = ApiRemoteSyncGateway.toBookingPayload(httpsPhotoMap);
    expect(payload2['photo'], 'https://cdn.fixy.dz/p.jpg');
  });
}
