import 'dart:convert';

import '../../../../core/database/db_base_table.dart';
import '../../../../data/models.dart';

class ProviderDB extends DBBaseTable {
  ProviderDB._internal();
  static final ProviderDB _instance = ProviderDB._internal();
  factory ProviderDB() => _instance;
  static ProviderDB get instance => _instance;

  @override
  String get tableName => 'providers';

  static const String sqlTable = '''
    CREATE TABLE IF NOT EXISTS providers (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      phone TEXT NOT NULL,
      category TEXT NOT NULL,
      wilaya TEXT NOT NULL,
      commune TEXT NOT NULL,
      coverage_json TEXT NOT NULL DEFAULT '[]',
      bio TEXT NOT NULL DEFAULT '',
      years_experience INTEGER NOT NULL DEFAULT 0,
      services_json TEXT NOT NULL DEFAULT '[]',
      photo TEXT,
      verified INTEGER NOT NULL DEFAULT 0,
      available INTEGER NOT NULL DEFAULT 1,
      available_weekend INTEGER NOT NULL DEFAULT 0,
      urgent INTEGER NOT NULL DEFAULT 0
    )
  ''';

  Map<String, dynamic> toDbMap(Provider provider) => {
    'id': provider.id,
    'name': provider.name,
    'phone': provider.phone,
    'category': provider.category.name,
    'wilaya': provider.wilaya,
    'commune': provider.commune,
    'coverage_json': jsonEncode(provider.coverage),
    'bio': provider.bio,
    'years_experience': provider.yearsExperience,
    'services_json': jsonEncode([
      for (final s in provider.services) s.toJson(),
    ]),
    'photo': provider.photo,
    'verified': provider.verified ? 1 : 0,
    'available': provider.available ? 1 : 0,
    'available_weekend': provider.availableWeekend ? 1 : 0,
    'urgent': provider.urgent ? 1 : 0,
  };

  Provider fromDbMap(Map<String, dynamic> map) {
    final rawCoverage = map['coverage_json'] as String?;
    final parsedCoverage = rawCoverage == null || rawCoverage.isEmpty
        ? const <dynamic>[]
        : jsonDecode(rawCoverage) as List<dynamic>;

    final rawServices = map['services_json'] as String?;
    final parsedServices = rawServices == null || rawServices.isEmpty
        ? const <dynamic>[]
        : jsonDecode(rawServices) as List<dynamic>;

    return Provider(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
      category: Category.byName(map['category'] as String),
      wilaya: map['wilaya'] as String,
      commune: map['commune'] as String,
      coverage: [for (final c in parsedCoverage) c as String],
      bio: map['bio'] as String? ?? '',
      yearsExperience: map['years_experience'] as int? ?? 0,
      services: [
        for (final item in parsedServices)
          ServiceRate.fromJson(Map<String, dynamic>.from(item as Map)),
      ],
      photo: map['photo'] as String?,
      verified: (map['verified'] as int? ?? 0) == 1,
      available: (map['available'] as int? ?? 1) == 1,
      availableWeekend: (map['available_weekend'] as int? ?? 0) == 1,
      urgent: (map['urgent'] as int? ?? 0) == 1,
    );
  }

  Future<List<Provider>> getAllProviders() async {
    final rows = await getRecords();
    return [for (final row in rows) fromDbMap(row)];
  }

  Future<Provider?> getProviderById(String id) async {
    final row = await getRecordById(id);
    return row == null ? null : fromDbMap(row);
  }

  Future<bool> insertProvider(Provider provider) =>
      insertRecord(toDbMap(provider));

  Future<bool> updateProvider(Provider provider) =>
      updateRecord(provider.id, toDbMap(provider));

  Future<bool> insertProviders(List<Provider> providers) =>
      insertBatch([for (final provider in providers) toDbMap(provider)]);
}
