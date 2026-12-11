import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models.dart';
import '../../../services/favorite_service.dart';
import '../../../services/provider_service.dart';
import '../../auth/logic/auth_cubit.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._service, this._providers, this._auth)
    : super(const FavoritesState(0));
  final FavoriteService _service;
  final ProviderService _providers;
  final AuthCubit _auth;
  Set<String> idsFor(String userId) => _service.idsFor(userId);
  bool isFavorite(String id) =>
      _auth.user != null && _service.idsFor(_auth.user!.id).contains(id);
  List<Provider> get favoriteProviders => _auth.user == null
      ? []
      : [
          for (final id in _service.idsFor(_auth.user!.id))
            ?_providers.byId(id),
        ];
  Future<bool> toggleFavorite(String id) async {
    final added = await _service.toggle(_auth.user!.id, id);
    emit(FavoritesState(state.revision + 1));
    return added;
  }
}
