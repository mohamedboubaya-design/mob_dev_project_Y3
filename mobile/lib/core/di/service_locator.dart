import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../features/auth/data/repositories/user_db.dart';
import '../../features/auth/data/repositories/user_repository.dart';
import '../../features/favorites/data/repositories/favorite_db.dart';
import '../../features/favorites/data/repositories/favorite_repository.dart';
import '../../features/providers/data/repositories/provider_db.dart';
import '../../features/providers/data/repositories/provider_repository.dart';
import '../../features/providers/data/repositories/remote_provider_repository.dart';
import '../../features/requests/data/repositories/request_db.dart';
import '../../features/requests/data/repositories/request_repository.dart';
import '../../features/reviews/data/repositories/review_db.dart';
import '../../features/reviews/data/repositories/review_repository.dart';
import '../database/db_helper.dart';
import '../network/api_client.dart';
import '../sync/offline_sync_service.dart';
import '../sync/remote_sync_gateway.dart';

final getIt = GetIt.instance;

bool _ffiInitialized = false;

Future<void> setupServiceLocator() async {
  if (!_ffiInitialized &&
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    _ffiInitialized = true;
  }

  if (!getIt.isRegistered<DBHelper>()) {
    getIt.registerLazySingleton<DBHelper>(() => DBHelper.instance);
  }
  if (!getIt.isRegistered<UserDB>()) {
    getIt.registerLazySingleton<UserDB>(() => UserDB.instance);
  }
  if (!getIt.isRegistered<ProviderDB>()) {
    getIt.registerLazySingleton<ProviderDB>(() => ProviderDB.instance);
  }
  if (!getIt.isRegistered<RequestDB>()) {
    getIt.registerLazySingleton<RequestDB>(() => RequestDB.instance);
  }
  if (!getIt.isRegistered<ReviewDB>()) {
    getIt.registerLazySingleton<ReviewDB>(() => ReviewDB.instance);
  }
  if (!getIt.isRegistered<FavoriteDB>()) {
    getIt.registerLazySingleton<FavoriteDB>(() => FavoriteDB.instance);
  }
  if (!getIt.isRegistered<AbstractUserRepository>()) {
    getIt.registerLazySingleton<AbstractUserRepository>(
      () => LocalUserRepository(db: getIt<UserDB>()),
    );
  }
  if (!getIt.isRegistered<AbstractProviderRepository>()) {
    getIt.registerLazySingleton<AbstractProviderRepository>(
      () => LocalProviderRepository(db: getIt<ProviderDB>()),
    );
  }
  if (!getIt.isRegistered<AbstractRequestRepository>()) {
    getIt.registerLazySingleton<AbstractRequestRepository>(
      () => LocalRequestRepository(db: getIt<RequestDB>()),
    );
  }
  if (!getIt.isRegistered<AbstractReviewRepository>()) {
    getIt.registerLazySingleton<AbstractReviewRepository>(
      () => LocalReviewRepository(db: getIt<ReviewDB>()),
    );
  }
  if (!getIt.isRegistered<AbstractFavoriteRepository>()) {
    getIt.registerLazySingleton<AbstractFavoriteRepository>(
      () => LocalFavoriteRepository(db: getIt<FavoriteDB>()),
    );
  }
  if (!getIt.isRegistered<ApiClient>()) {
    getIt.registerLazySingleton<ApiClient>(() => ApiClient());
  }
  if (!getIt.isRegistered<RemoteProviderRepository>()) {
    getIt.registerLazySingleton<RemoteProviderRepository>(
      () => RemoteProviderRepository(getIt<ApiClient>()),
    );
  }
  if (!getIt.isRegistered<RemoteSyncGateway>()) {
    getIt.registerLazySingleton<RemoteSyncGateway>(
      () => ApiRemoteSyncGateway(getIt<ApiClient>()),
    );
  }
  if (!getIt.isRegistered<OfflineSyncService>()) {
    getIt.registerLazySingleton<OfflineSyncService>(
      () => OfflineSyncService(
        requestDb: getIt<RequestDB>(),
        remoteGateway: getIt<RemoteSyncGateway>(),
      ),
    );
  }
}
