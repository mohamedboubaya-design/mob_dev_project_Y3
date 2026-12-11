import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiFailure implements Exception {
  const ApiFailure(this.reason, {this.code = 0});

  final String reason;
  final int code;

  bool get offline => code == 0;

  @override
  String toString() => reason;
}

class ApiClient {
  ApiClient({http.Client? pipe, String? home})
      : _pipe = pipe ?? http.Client(),
        _home = (home ?? ApiClient.address).replaceAll(RegExp(r'/+$'), '');

  static const address = String.fromEnvironment('FIXY_API', defaultValue: 'https://fixy-api.onrender.com');
  static const patience = Duration(seconds: 25);

  final http.Client _pipe;
  final String _home;
  String? _badge;

  void wearBadge(String? token) => _badge = token;

  bool get signedIn => _badge != null;

  Future<dynamic> fetch(String path, {Map<String, Object?> query = const {}}) =>
      _go(() => _pipe.get(_spot(path, query), headers: _papers()));

  Future<dynamic> post(String path, Object body) =>
      _go(() => _pipe.post(_spot(path), headers: _papers(), body: jsonEncode(body)));

  Future<dynamic> patch(String path, Object body) =>
      _go(() => _pipe.patch(_spot(path), headers: _papers(), body: jsonEncode(body)));

  Future<dynamic> delete(String path) => _go(() => _pipe.delete(_spot(path), headers: _papers()));

  Uri _spot(String path, [Map<String, Object?> query = const {}]) {
    final kept = <String, String>{
      for (final pair in query.entries)
        if (pair.value != null && '${pair.value}'.isNotEmpty) pair.key: '${pair.value}',
    };
    return Uri.parse('$_home$path').replace(queryParameters: kept.isEmpty ? null : kept);
  }

  Map<String, String> _papers() => {
        'Accept': 'application/json',
        'Content-Type': 'application/json; charset=utf-8',
        if (_badge != null) 'Authorization': 'Bearer $_badge',
      };

  Future<dynamic> _go(Future<http.Response> Function() knock) async {
    final http.Response reply;
    try {
      reply = await knock().timeout(patience);
    } on TimeoutException {
      throw const ApiFailure('Le serveur met trop de temps à répondre.');
    } on http.ClientException {
      throw const ApiFailure('Pas de connexion au serveur. Vérifiez votre internet.');
    }

    final text = utf8.decode(reply.bodyBytes);
    final body = text.isEmpty ? null : jsonDecode(text);

    if (reply.statusCode >= 200 && reply.statusCode < 300) return body;

    var why = 'Erreur serveur (${reply.statusCode}).';
    if (body is Map && body['detail'] is String) {
      why = body['detail'] as String;
      final slips = body['errors'];
      if (slips is List && slips.isNotEmpty && slips.first is Map) {
        why = '${slips.first['field']} : ${slips.first['message']}';
      }
    }
    throw ApiFailure(why, code: reply.statusCode);
  }
}
