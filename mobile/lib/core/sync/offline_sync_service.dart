import 'package:flutter/foundation.dart';

import '../../features/requests/data/repositories/request_db.dart';
import 'remote_sync_gateway.dart';

/// Synchronizes locally stored unsynced service requests (`is_synced = 0`)
/// with the remote backend via [RemoteSyncGateway].
class OfflineSyncService {
  OfflineSyncService({
    required this._requestDb,
    required this._remoteGateway,
  });

  final RequestDB _requestDb;
  final RemoteSyncGateway _remoteGateway;

  /// Pushes every unsynced request to the remote gateway and marks only those
  /// that return `true` as `is_synced = 1`.
  ///
  /// Errors are caught per item so a single failure never blocks other rows.
  /// Returns the number of requests successfully synchronized.
  Future<int> syncPendingRequests() async {
    final pending = await _requestDb.getUnsyncedRequests();
    var syncedCount = 0;

    for (final row in pending) {
      final id = row['id'] as String?;
      if (id == null || id.isEmpty) continue;

      try {
        final ok = await _remoteGateway.pushRequest(row);
        if (ok) {
          final updated = await _requestDb.markAsSynced(id);
          if (updated > 0) syncedCount++;
        }
      } catch (e, stackTrace) {
        debugPrint(
          'OfflineSyncService: failed to sync request $id: $e\n$stackTrace',
        );
      }
    }

    return syncedCount;
  }
}
