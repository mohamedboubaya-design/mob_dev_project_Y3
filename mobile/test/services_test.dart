import 'package:fixy/core/database/db_helper.dart';
import 'package:fixy/core/di/service_locator.dart';
import 'package:fixy/data/local_store.dart';
import 'package:fixy/data/models.dart';
import 'package:fixy/data/seed.dart';
import 'package:fixy/services/auth_service.dart';
import 'package:fixy/services/provider_service.dart';
import 'package:fixy/core/di/app_dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  late AppDependencies s;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await setupServiceLocator();
    await DBHelper.openTestDatabase();
    s = await AppDependencies.load();
  });

  tearDownAll(() async {
    await DBHelper.closeDatabase();
  });

  Future<ServiceRequest> newRequest() async {
    await s.auth.login(demoClientPhone, demoPassword);
    return s.requests.createRequest(
      provider: s.providers.byId('p01')!,
      service: 'Diagnostic fuite',
      description: 'Fuite sous l’évier de la cuisine.',
      address: 'Cité 5 Juillet, Bab Ezzouar',
      scheduledAt: DateTime.now().add(const Duration(days: 1)),
    );
  }

  group('Comptes', () {
    test(
      'inscription, choix du type, puis connexion avec le même mot de passe',
      () async {
        await s.auth.register(
          name: 'Lina Benali',
          phone: '0770 12 34 56',
          password: 'secret1',
        );
        expect(s.auth.user!.role, isNull);
        await s.auth.chooseRole(Role.client);
        await s.auth.logout();
        await s.auth.login('0770123456', 'secret1');
        expect(s.auth.user!.name, 'Lina Benali');
        expect(s.auth.user!.role, Role.client);
      },
    );

    test(
      'mauvais mot de passe refusé, mot de passe jamais stocké en clair',
      () async {
        expect(
          () => s.auth.login(demoClientPhone, 'faux'),
          throwsA(isA<FixyException>()),
        );
        expect(s.auth.byId('c01')!.passwordHash, isNot(contains(demoPassword)));
      },
    );

    test('numéro invalide ou déjà utilisé refusé', () async {
      expect(
        () => s.auth.register(
          name: 'Test User',
          phone: '0212345678',
          password: 'secret1',
        ),
        throwsA(isA<FixyException>()),
      );
      expect(
        () => s.auth.register(
          name: 'Test User',
          phone: demoClientPhone,
          password: 'secret1',
        ),
        throwsA(isA<FixyException>()),
      );
    });
  });

  group('Cycle de vie d’une demande (4 statuts)', () {
    test('En attente → Acceptée → Terminée → avis unique', () async {
      final r = await newRequest();
      expect(r.status, RequestStatus.enAttente);

      await s.auth.logout();
      await s.auth.login(demoProviderPhone, demoPassword);
      expect(s.requests.incoming.map((x) => x.id), contains(r.id));
      await s.requests.accept(r.id);
      expect(s.requests.byId(r.id)!.status, RequestStatus.acceptee);
      await s.requests.finish(r.id);
      expect(s.requests.byId(r.id)!.status, RequestStatus.terminee);

      await s.auth.logout();
      await s.auth.login(demoClientPhone, demoPassword);
      final before = s.providers.rating('p01').count;
      await s.reviews.addReview(s.requests.byId(r.id)!, 5, 'Parfait');
      expect(s.providers.rating('p01').count, before + 1);
      expect(
        () => s.reviews.addReview(s.requests.byId(r.id)!, 4, 'Encore'),
        throwsA(isA<FixyException>()),
      );
    });

    test('pas d’avis avant que le service soit terminé', () async {
      final r = await newRequest();
      expect(
        () => s.reviews.addReview(r, 5, 'Trop tôt'),
        throwsA(isA<FixyException>()),
      );
    });

    test(
      'refus du prestataire → Annulée (refusée), puis plus rien n’est possible',
      () async {
        final r = await newRequest();
        await s.auth.logout();
        await s.auth.login(demoProviderPhone, demoPassword);
        await s.requests.refuse(r.id);
        final after = s.requests.byId(r.id)!;
        expect(after.status, RequestStatus.annulee);
        expect(after.refused, isTrue);
        expect(() => s.requests.accept(r.id), throwsA(isA<FixyException>()));
      },
    );

    test(
      'le client annule ; une demande terminée ne peut plus être annulée',
      () async {
        final r = await newRequest();
        await s.requests.cancel(r.id);
        expect(s.requests.byId(r.id)!.status, RequestStatus.annulee);
        expect(
          () => s.requests.cancel('r_demo1'),
          throwsA(isA<FixyException>()),
        ); // already Terminée
      },
    );

    test('un prestataire ne peut pas accepter la demande d’un autre', () async {
      final r = await newRequest();
      await s.auth.logout();
      await s.auth.login('0771234503', demoPassword); // Sofiane, électricien
      expect(() => s.requests.accept(r.id), throwsA(isA<FixyException>()));
    });

    test('date passée et description vide refusées', () async {
      await s.auth.login(demoClientPhone, demoPassword);
      expect(
        () => s.requests.createRequest(
          provider: s.providers.byId('p01')!,
          service: 'x',
          description: 'trop',
          address: 'Bab Ezzouar',
          scheduledAt: DateTime.now().add(const Duration(days: 1)),
        ),
        throwsA(isA<FixyException>()),
      );
      expect(
        () => s.requests.createRequest(
          provider: s.providers.byId('p01')!,
          service: 'x',
          description: 'Une description assez longue',
          address: 'Bab Ezzouar',
          scheduledAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        throwsA(isA<FixyException>()),
      );
    });
  });

  group('Recherche et filtres', () {
    test('par métier, wilaya, note minimale et prix', () {
      final plombiersAlger = s.providers.search(
        const ProviderQuery(category: Category.plombier, wilaya: 'Alger'),
      );
      expect(
        plombiersAlger.every(
          (p) => p.category == Category.plombier && p.wilaya == 'Alger',
        ),
        isTrue,
      );
      expect(plombiersAlger, isNotEmpty);

      final top = s.providers.search(const ProviderQuery(minRating: 4.8));
      expect(top.every((p) => s.providers.rating(p.id).average >= 4.8), isTrue);

      final cheap = s.providers.search(const ProviderQuery(maxPrice: 1500));
      expect(cheap.every((p) => p.fromPrice <= 1500), isTrue);
    });

    test('recherche texte sans accents : "electricien hydra"', () {
      final r = s.providers.search(
        const ProviderQuery(text: 'electricien hydra'),
      );
      expect(r.map((p) => p.id), contains('p03'));
    });

    test('tri par prix croissant', () {
      final r = s.providers.search(const ProviderQuery(sort: SortBy.priceAsc));
      for (var i = 1; i < r.length; i++) {
        expect(r[i - 1].fromPrice <= r[i].fromPrice, isTrue);
      }
    });
  });

  test('favoris : ajout puis retrait', () async {
    await s.auth.login(demoClientPhone, demoPassword);
    expect(await s.favorites.toggleFavorite('p03'), isTrue);
    expect(s.favorites.isFavorite('p03'), isTrue);
    expect(await s.favorites.toggleFavorite('p03'), isFalse);
    expect(s.favorites.favoriteProviders, isEmpty);
  });

  test(
    'les données survivent à un redémarrage (rechargement depuis le stockage)',
    () async {
      final r = await newRequest();
      await s.favorites.toggleFavorite('p05');
      // Verify SharedPreferences holds only lightweight flags, not collection JSON.
      final store = await LocalStore.open();
      for (final legacyKey in StoreKeys.legacyCollectionKeys) {
        expect(store.hasKey(legacyKey), isFalse);
      }

      // Fresh AppDependencies over the same SQLite database + prefs = app after a restart.
      final restarted = await AppDependencies.load();
      expect(restarted.requests.byId(r.id)?.description, r.description);
      expect(restarted.favorites.idsFor('c01'), contains('p05'));
      expect(restarted.auth.user?.id, 'c01');
      expect(restarted.providers.all.length, 14);
      expect(restarted.reviews.forProvider('p01'), isNotEmpty);
    },
  );

  test('profil prestataire : prix à 0 refusé', () async {
    final p = s.providers.byId('p02')!;
    p.services = [ServiceRate(name: 'Test', priceDa: 0)];
    expect(() => s.providers.saveProvider(p), throwsA(isA<FixyException>()));
  });
}
