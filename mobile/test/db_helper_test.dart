import 'package:fixy/core/database/db_helper.dart';
import 'package:fixy/core/di/service_locator.dart';
import 'package:fixy/data/models.dart';
import 'package:fixy/features/auth/data/repositories/user_db.dart';
import 'package:fixy/features/favorites/data/repositories/favorite_db.dart';
import 'package:fixy/features/providers/data/repositories/provider_db.dart';
import 'package:fixy/features/requests/data/repositories/request_db.dart';
import 'package:fixy/features/reviews/data/repositories/review_db.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    await setupServiceLocator();
  });

  setUp(() async {
    await DBHelper.openTestDatabase();
  });

  tearDownAll(() async {
    await DBHelper.closeDatabase();
  });

  test('GetIt registers DBHelper and all 5 table singletons', () {
    expect(identical(getIt<DBHelper>(), DBHelper.instance), isTrue);
    expect(identical(getIt<UserDB>(), UserDB.instance), isTrue);
    expect(identical(getIt<ProviderDB>(), ProviderDB.instance), isTrue);
    expect(identical(getIt<RequestDB>(), RequestDB.instance), isTrue);
    expect(identical(getIt<ReviewDB>(), ReviewDB.instance), isTrue);
    expect(identical(getIt<FavoriteDB>(), FavoriteDB.instance), isTrue);
  });

  test('UserDB supports insert, read, update, and delete', () async {
    final db = UserDB.instance;
    final user = AppUser(
      id: 'u_test_1',
      name: 'Amine Haddad',
      phone: '0550112233',
      email: 'amine@fixy.dz',
      passwordHash: 'hash_123',
      role: Role.client,
      addresses: [
        SavedAddress(
          label: 'Domicile',
          line: 'Cité 5 Juillet',
          commune: 'Bab Ezzouar',
          wilaya: 'Alger',
        ),
      ],
      notifyRequests: true,
      notifyPromos: false,
    );

    expect(await db.insertUser(user), isTrue);

    final loaded = await db.getUserById('u_test_1');
    expect(loaded, isNotNull);
    expect(loaded!.name, 'Amine Haddad');
    expect(loaded.role, Role.client);
    expect(loaded.addresses.length, 1);
    expect(loaded.notifyRequests, isTrue);
    expect(loaded.notifyPromos, isFalse);

    user.name = 'Amine Updated';
    user.role = Role.prestataire;
    user.notifyPromos = true;
    expect(await db.updateUser(user), isTrue);

    final updated = await db.getUserById('u_test_1');
    expect(updated!.name, 'Amine Updated');
    expect(updated.role, Role.prestataire);
    expect(updated.notifyPromos, isTrue);

    expect(await db.deleteRecord('u_test_1'), isTrue);
    expect(await db.getUserById('u_test_1'), isNull);
  });

  test('ProviderDB supports insert, read, update, and delete', () async {
    final db = ProviderDB.instance;
    final provider = Provider(
      id: 'p_test_1',
      name: 'Karim Benali',
      phone: '0661234501',
      category: Category.plombier,
      wilaya: 'Alger',
      commune: 'Bab Ezzouar',
      coverage: ['Dar El Beïda', 'Bordj El Kiffan'],
      bio: 'Plombier qualifié.',
      yearsExperience: 12,
      services: [ServiceRate(name: 'Diagnostic fuite', priceDa: 1500)],
      verified: true,
      available: true,
      availableWeekend: false,
      urgent: true,
    );

    expect(await db.insertProvider(provider), isTrue);

    final loaded = await db.getProviderById('p_test_1');
    expect(loaded, isNotNull);
    expect(loaded!.category, Category.plombier);
    expect(loaded.services.single.priceDa, 1500);
    expect(loaded.verified, isTrue);
    expect(loaded.urgent, isTrue);

    provider.bio = 'Nouveau bio mis à jour.';
    provider.available = false;
    provider.availableWeekend = true;
    expect(await db.updateProvider(provider), isTrue);

    final updated = await db.getProviderById('p_test_1');
    expect(updated!.bio, 'Nouveau bio mis à jour.');
    expect(updated.available, isFalse);
    expect(updated.availableWeekend, isTrue);

    expect(await db.deleteRecord('p_test_1'), isTrue);
    expect(await db.getProviderById('p_test_1'), isNull);
  });

  test('RequestDB supports insert, read, update, and delete with geo and sync flags', () async {
    final db = RequestDB.instance;
    final scheduled = DateTime(2026, 12, 10, 14, 30);
    final created = DateTime(2026, 12, 5, 16, 0);
    final request = ServiceRequest(
      id: 'r_test_1',
      clientId: 'c01',
      clientName: 'Amine Haddad',
      clientPhone: '0550112233',
      providerId: 'p01',
      service: 'Diagnostic fuite',
      description: 'Fuite sous évier cuisine.',
      address: 'Cité 5 Juillet, Bab Ezzouar',
      latitude: 36.7219,
      longitude: 3.1864,
      scheduledAt: scheduled,
      createdAt: created,
      status: RequestStatus.enAttente,
      reviewed: false,
      isSynced: false,
    );

    expect(await db.insertRequest(request), isTrue);

    final loaded = await db.getRequestById('r_test_1');
    expect(loaded, isNotNull);
    expect(loaded!.latitude, closeTo(36.7219, 0.0001));
    expect(loaded.longitude, closeTo(3.1864, 0.0001));
    expect(loaded.scheduledAt, scheduled);
    expect(loaded.isSynced, isFalse);

    request.status = RequestStatus.terminee;
    request.reviewed = true;
    request.isSynced = true;
    expect(await db.updateRequest(request), isTrue);

    final updated = await db.getRequestById('r_test_1');
    expect(updated!.status, RequestStatus.terminee);
    expect(updated.reviewed, isTrue);
    expect(updated.isSynced, isTrue);

    expect(await db.deleteRecord('r_test_1'), isTrue);
    expect(await db.getRequestById('r_test_1'), isNull);
  });

  test('ReviewDB supports insert, read, update, and delete', () async {
    final db = ReviewDB.instance;
    final created = DateTime(2026, 12, 5, 15, 0);
    final review = Review(
      id: 'rev_test_1',
      providerId: 'p01',
      requestId: 'r_test_1',
      authorId: 'c01',
      authorName: 'Amine Haddad',
      stars: 4,
      comment: 'Bon service.',
      createdAt: created,
    );

    expect(await db.insertReview(review), isTrue);

    final list = await db.getReviewsForProvider('p01');
    expect(list.length, 1);
    expect(list.first.stars, 4);
    expect(list.first.createdAt, created);

    final edited = Review(
      id: 'rev_test_1',
      providerId: 'p01',
      requestId: 'r_test_1',
      authorId: 'c01',
      authorName: 'Amine Haddad',
      stars: 5,
      comment: 'Service excellent !',
      createdAt: created,
    );
    expect(await db.updateReview(edited), isTrue);

    final reloaded = await db.getReviewById('rev_test_1');
    expect(reloaded!.stars, 5);
    expect(reloaded.comment, 'Service excellent !');

    expect(await db.deleteRecord('rev_test_1'), isTrue);
    expect(await db.getReviewById('rev_test_1'), isNull);
  });

  test('FavoriteDB supports insert, read, update, and delete', () async {
    final db = FavoriteDB.instance;
    expect(await db.addFavorite('c01', 'p01'), isTrue);
    expect(await db.addFavorite('c01', 'p03'), isTrue);

    final ids = await db.getProviderIdsForUser('c01');
    expect(ids, containsAll(['p01', 'p03']));

    final favId = FavoriteDB.recordId('c01', 'p01');
    final newTime = DateTime(2026, 12, 6, 10, 0);
    expect(
      await db.updateRecord(
        favId,
        db.toDbMap(
          FavoriteEntry(
            id: favId,
            userId: 'c01',
            providerId: 'p01',
            createdAt: newTime,
          ),
        ),
      ),
      isTrue,
    );
    final row = await db.getRecordById(favId);
    expect(row, isNotNull);
    expect(db.fromDbMap(row!).createdAt, newTime);

    expect(await db.removeFavorite('c01', 'p01'), isTrue);
    expect(await db.getProviderIdsForUser('c01'), equals({'p03'}));

    expect(await db.clearTable(), isTrue);
    expect(await db.getAllFavorites(), isEmpty);
  });
}
