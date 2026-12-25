import 'package:flutter/foundation.dart';

import '../network/api_client.dart';

/// Gateway contract for pushing locally queued service requests to the backend.
abstract class RemoteSyncGateway {
  /// Returns `true` only when the remote server confirms the request was saved.
  Future<bool> pushRequest(Map<String, dynamic> requestMap);
}

/// Production implementation targeting the FastAPI `POST /requests` endpoint
/// defined in `backend/routes/bookings.py` / `backend/shapes.py` (`Booking`).
class ApiRemoteSyncGateway implements RemoteSyncGateway {
  ApiRemoteSyncGateway(this._api);

  final ApiClient _api;

  /// Maps a SQLite `requests` row into the JSON payload expected by `POST /requests`.
  static Map<String, dynamic> toBookingPayload(
    Map<String, dynamic> requestMap,
  ) {
    final rawPhoto = requestMap['photo'] as String?;
    final photoUrl =
        (rawPhoto != null && rawPhoto.startsWith('https://')) ? rawPhoto : null;

    return <String, dynamic>{
      'provider_id': requestMap['provider_id'],
      'service': requestMap['service'],
      'description': requestMap['description'],
      'address': requestMap['address'],
      if (requestMap['latitude'] != null)
        'latitude': (requestMap['latitude'] as num).toDouble(),
      if (requestMap['longitude'] != null)
        'longitude': (requestMap['longitude'] as num).toDouble(),
      'scheduled_at': requestMap['scheduled_at'],
      'photo': ?photoUrl,
    };
  }

  @override
  Future<bool> pushRequest(Map<String, dynamic> requestMap) async {
    try {
      final payload = toBookingPayload(requestMap);
      await _api.post('/requests', payload);
      return true;
    } on ApiFailure catch (e) {
      debugPrint(
        'ApiRemoteSyncGateway.pushRequest failed (${e.code}): ${e.reason}',
      );
      return false;
    } catch (e, stackTrace) {
      debugPrint(
        'ApiRemoteSyncGateway.pushRequest unexpected error: $e\n$stackTrace',
      );
      return false;
    }
  }
}
