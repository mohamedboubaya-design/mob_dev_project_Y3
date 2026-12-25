import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/sync/sync_worker.dart';
import '../../../data/models.dart';
import '../../../services/request_service.dart';
import '../../auth/logic/auth_cubit.dart';
import 'requests_state.dart';

class RequestsCubit extends Cubit<RequestsState> {
  RequestsCubit(this._service, this._auth) : super(const RequestsState(0));
  final RequestService _service;
  final AuthCubit _auth;
  AppUser get _user => _auth.user!;
  List<ServiceRequest> get myRequests =>
      _auth.user == null ? [] : _service.forClient(_user.id);
  List<ServiceRequest> get incoming =>
      _auth.user == null ? [] : _service.forProvider(_user.id);
  ServiceRequest? byId(String id) => _service.byId(id);
  int incomingCount(RequestStatus status) =>
      incoming.where((r) => r.status == status).length;
  int get newIncoming => incoming
      .where(
        (r) =>
            r.status == RequestStatus.enAttente &&
            DateTime.now().difference(r.createdAt) < const Duration(hours: 24),
      )
      .length;
  Future<T> _run<T>(Future<T> Function() work) async {
    final value = await work();
    emit(RequestsState(state.revision + 1));
    return value;
  }

  Future<ServiceRequest> createRequest({
    required Provider provider,
    required String service,
    required String description,
    required String address,
    required DateTime scheduledAt,
    String? photo,
  }) => _run(() async {
    final created = await _service.create(
      client: _user,
      provider: provider,
      service: service,
      description: description,
      address: address,
      scheduledAt: scheduledAt,
      photo: photo,
    );
    await SyncScheduler.scheduleImmediateSync();
    return created;
  });
  Future<void> accept(String id) =>
      _run(() => _service.accept(id, providerId: _user.id));
  Future<void> refuse(String id) =>
      _run(() => _service.refuse(id, providerId: _user.id));
  Future<void> finish(String id) =>
      _run(() => _service.finish(id, providerId: _user.id));
  Future<void> cancel(String id) =>
      _run(() => _service.cancel(id, clientId: _user.id));
  Future<void> markReviewed(String id) => _run(() => _service.markReviewed(id));
}
