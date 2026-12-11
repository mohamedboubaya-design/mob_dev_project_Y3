import '../../../../core/network/api_client.dart';
import '../../../../data/models.dart';

class RemoteProviderRepository {
  RemoteProviderRepository(this._api);

  final ApiClient _api;

  Future<List<Provider>> fetchProviders({
    String? wilaya,
    Category? category,
    double? minRating,
    int? maxPrice,
  }) async {
    final batch = await _api.fetch('/providers', query: {
      'wilaya': wilaya,
      'category': category?.name,
      'min_rating': minRating != null && minRating > 0 ? minRating : null,
      'max_price': maxPrice,
    }) as List;
    return [for (final raw in batch) _shape(raw as Map<String, dynamic>)];
  }

  Future<Provider?> fetchProvider(String id) async {
    try {
      return _shape(await _api.fetch('/providers/$id') as Map<String, dynamic>);
    } on ApiFailure catch (miss) {
      if (miss.code == 404) return null;
      rethrow;
    }
  }

  Provider _shape(Map<String, dynamic> raw) => Provider(
        id: raw['id'] as String,
        name: raw['name'] as String,
        phone: raw['phone'] as String,
        category: Category.byName(raw['category'] as String),
        wilaya: raw['wilaya'] as String,
        commune: raw['commune'] as String,
        coverage: [for (final town in raw['coverage'] as List? ?? const []) town as String],
        bio: raw['bio'] as String? ?? '',
        yearsExperience: (raw['years_experience'] as num? ?? 0).toInt(),
        services: [
          for (final rate in raw['services'] as List? ?? const [])
            ServiceRate(
              name: (rate as Map)['name'] as String,
              priceDa: (rate['priceDa'] as num).toInt(),
            ),
        ],
        photo: raw['photo'] as String?,
        verified: raw['verified'] as bool? ?? false,
        available: raw['available'] as bool? ?? true,
        availableWeekend: raw['available_weekend'] as bool? ?? false,
        urgent: raw['urgent'] as bool? ?? false,
      );
}
