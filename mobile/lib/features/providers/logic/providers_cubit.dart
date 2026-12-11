import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models.dart';
import '../../../services/provider_service.dart';
import '../../auth/logic/auth_cubit.dart';
import '../../reviews/logic/reviews_cubit.dart';
import 'providers_state.dart';

class ProvidersCubit extends Cubit<ProvidersState> {
  ProvidersCubit(this._service, this._reviews, this._auth)
    : super(const ProvidersState());
  final ProviderService _service;
  final ReviewsCubit _reviews;
  final AuthCubit _auth;
  SavedAddress? get location =>
      state.location ??
      ((_auth.user?.addresses.isNotEmpty ?? false)
          ? _auth.user!.addresses.first
          : null);
  Provider? get myProvider => _auth.user == null ? null : byId(_auth.user!.id);
  Provider? byId(String id) => _service.byId(id);
  List<Provider> get all => _service.all;
  void setLocation(SavedAddress value) =>
      emit(ProvidersState(location: value, revision: state.revision + 1));
  void clearLocation() => emit(ProvidersState(revision: state.revision + 1));
  List<Provider> search(ProviderQuery query) =>
      _service.search(query, (id) => _reviews.rating(id).average);
  List<Provider> popular({int limit = 6}) =>
      search(const ProviderQuery(sort: SortBy.recommended))
          .where((p) => _reviews.rating(p.id).count >= 3)
          .take(limit)
          .toList();
  RatingSummary rating(String id) => _reviews.rating(id);
  Future<void> saveProvider(Provider value) async {
    await _service.save(value);
    _emit();
  }

  Future<void> refreshFromServer() async {
    if (await _service.pullFromServer()) _emit();
  }

  void _emit() => emit(
    ProvidersState(location: state.location, revision: state.revision + 1),
  );
}
