import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;

import 'service_locator.dart';
import '../../data/local_store.dart';
import '../../data/models.dart';
import '../../data/seed.dart';
import '../../features/auth/data/repositories/user_db.dart';
import '../../features/favorites/data/repositories/favorite_db.dart';
import '../../features/providers/data/repositories/provider_db.dart';
import '../../features/requests/data/repositories/request_db.dart';
import '../../features/reviews/data/repositories/review_db.dart';
import '../../features/auth/logic/auth_cubit.dart';
import '../../features/favorites/logic/favorites_cubit.dart';
import '../../features/providers/logic/providers_cubit.dart';
import '../../features/requests/logic/requests_cubit.dart';
import '../../features/reviews/logic/reviews_cubit.dart';
import '../../features/settings/logic/locale_cubit.dart';
import '../../services/auth_service.dart';
import '../../services/favorite_service.dart';
import '../../services/provider_service.dart';
import '../../services/request_service.dart';
import '../../services/review_service.dart';

/// Loads local data and composes the feature Cubits for app startup.
class AppDependencies {
  AppDependencies._(
    this.store,
    this.auth,
    this.providers,
    this.requests,
    this.reviews,
    this.favorites,
    this.locale,
  );
  final LocalStore store;
  final AuthCubit auth;
  final ProvidersCubit providers;
  final RequestsCubit requests;
  final ReviewsCubit reviews;
  final FavoritesCubit favorites;
  final LocaleCubit locale;

  static Future<AppDependencies> load() async {
    await setupServiceLocator();
    final store = await LocalStore.open();
    if (!kIsWeb) await _migrateLegacyCollectionsIfPresent(store);

    final authService = LocalAuthService(store);
    final providerService = LocalProviderService(store);
    final requestService = LocalRequestService(store);
    final reviewService = LocalReviewService(store);
    final favoriteService = LocalFavoriteService(store);
    if (!kIsWeb)
      await Future.wait([
        authService.init(),
        providerService.init(),
        requestService.init(),
        reviewService.init(),
        favoriteService.init(),
      ]);

    final needsSeed =
        !store.readBool(StoreKeys.seeded) ||
        (!kIsWeb && providerService.all.isEmpty);
    if (needsSeed) {
      final seed = buildSeed(DateTime.now());
      await authService.addAll(seed.users);
      await providerService.addAll(seed.providers);
      await reviewService.addAll(seed.reviews);
      await requestService.addAll(seed.requests);
      await store.writeBool(StoreKeys.seeded, true);
    }
    if (!kIsWeb) await store.clearLegacyCollections();

    final auth = AuthCubit(authService, store);
    final requests = RequestsCubit(requestService, auth);
    final reviews = ReviewsCubit(reviewService, auth, requests);
    final providers = ProvidersCubit(providerService, reviews, auth);
    final favorites = FavoritesCubit(favoriteService, providerService, auth);
    final locale = LocaleCubit(store);
    auth.onLogout = providers.clearLocation;
    final app = AppDependencies._(
      store,
      auth,
      providers,
      requests,
      reviews,
      favorites,
      locale,
    );
    unawaited(providers.refreshFromServer());
    return app;
  }

  static Future<void> _migrateLegacyCollectionsIfPresent(
    LocalStore store,
  ) async {
    if (store.hasKey(StoreKeys.users)) {
      final users = [
        for (final j in store.readList(StoreKeys.users)) AppUser.fromJson(j),
      ];
      if (users.isNotEmpty) {
        await (getIt.isRegistered<UserDB>() ? getIt<UserDB>() : UserDB.instance)
            .insertUsers(users);
      }
    }
    if (store.hasKey(StoreKeys.providers)) {
      final list = [
        for (final j in store.readList(StoreKeys.providers))
          Provider.fromJson(j),
      ];
      if (list.isNotEmpty) {
        await (getIt.isRegistered<ProviderDB>()
                ? getIt<ProviderDB>()
                : ProviderDB.instance)
            .insertProviders(list);
      }
    }
    if (store.hasKey(StoreKeys.requests)) {
      final list = [
        for (final j in store.readList(StoreKeys.requests))
          ServiceRequest.fromJson(j),
      ];
      if (list.isNotEmpty) {
        await (getIt.isRegistered<RequestDB>()
                ? getIt<RequestDB>()
                : RequestDB.instance)
            .insertRequests(list);
      }
    }
    if (store.hasKey(StoreKeys.reviews)) {
      final list = [
        for (final j in store.readList(StoreKeys.reviews)) Review.fromJson(j),
      ];
      if (list.isNotEmpty) {
        await (getIt.isRegistered<ReviewDB>()
                ? getIt<ReviewDB>()
                : ReviewDB.instance)
            .insertReviews(list);
      }
    }
    if (store.hasKey(StoreKeys.favorites)) {
      final favDb = getIt.isRegistered<FavoriteDB>()
          ? getIt<FavoriteDB>()
          : FavoriteDB.instance;
      for (final j in store.readList(StoreKeys.favorites)) {
        final uid = j['userId'] as String?;
        final pid = j['providerId'] as String?;
        if (uid != null && pid != null) {
          await favDb.addFavorite(uid, pid);
        }
      }
    }
    await store.clearLegacyCollections();
  }
}
