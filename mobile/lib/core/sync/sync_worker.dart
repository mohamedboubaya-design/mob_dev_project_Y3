import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

import '../di/service_locator.dart';
import 'offline_sync_service.dart';

const String fixySyncTaskName = 'fixy_sync_pending_requests';
const String _periodicUniqueName = 'fixy_periodic_sync_pending_requests';
const String _oneOffUniqueName = 'fixy_immediate_sync_pending_requests';

bool get _supportsWorkmanager =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    if (task != fixySyncTaskName) return true;

    try {
      await setupServiceLocator();
      final syncService = getIt<OfflineSyncService>();
      await syncService.syncPendingRequests();
      return true;
    } catch (e, stackTrace) {
      debugPrint('callbackDispatcher($task) failed: $e\n$stackTrace');
      return false;
    }
  });
}

/// Schedules background offline synchronization using `workmanager`.
///
/// All `Workmanager()` calls are guarded so Web, desktop, and unit tests
/// never crash.
class SyncScheduler {
  SyncScheduler._();

  static bool _initialized = false;

  static Future<void> initialize() async {
    if (!_supportsWorkmanager || _initialized) return;

    try {
      await Workmanager().initialize(callbackDispatcher);
      await Workmanager().registerPeriodicTask(
        _periodicUniqueName,
        fixySyncTaskName,
        frequency: const Duration(minutes: 15),
        constraints: Constraints(networkType: NetworkType.connected),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
      );
      _initialized = true;
    } on UnimplementedError {
      // No native workmanager implementation in unit/widget tests.
    } on MissingPluginException {
      // No native plugin channel available.
    }
  }

  static Future<void> scheduleImmediateSync() async {
    if (!_supportsWorkmanager) return;

    try {
      await Workmanager().registerOneOffTask(
        _oneOffUniqueName,
        fixySyncTaskName,
        constraints: Constraints(networkType: NetworkType.connected),
        existingWorkPolicy: ExistingWorkPolicy.replace,
      );
    } on UnimplementedError {
      // No native workmanager implementation in unit/widget tests.
    } on MissingPluginException {
      // No native plugin channel available.
    }
  }
}
