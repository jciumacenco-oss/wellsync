import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

/// Eroare afișabilă utilizatorului (mesajul vine din API sau din rețea).
class ApiException implements Exception {
  final String mesaj;
  final int? status;
  ApiException(this.mesaj, {this.status});

  @override
  String toString() => mesaj;
}

/// Clientul HTTP generic: trimite cereri JSON și transformă erorile în ApiException.
class ApiClient {
  static final http.Client _client = http.Client();

  /// Token-ul JWT al utilizatorului logat; se trimite în antetul Authorization.
  static String? token;

  /// Devine true după login; dacă serverul răspunde 401 atunci, sesiunea a expirat.
  static bool sesiuneActiva = false;

  /// Apelat când sesiunea expiră (setat în main.dart: duce utilizatorul la login).
  static void Function()? laSesiuneExpirata;
  static const Duration _timeout = Duration(seconds: 10);

  static Uri _uri(String path, Map<String, String>? query) {
    final base = Uri.parse(apiBaseUrl);
    return base.replace(
      path: path,
      queryParameters: (query == null || query.isEmpty) ? null : query,
    );
  }

  static Future<dynamic> _trimite(
    String metoda,
    String path, {
    Map<String, String>? query,
    Object? body,
  }) async {
    final uri = _uri(path, query);
    final headere = {
      'Content-Type': 'application/json; charset=utf-8',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    final corp = body == null ? null : jsonEncode(body);

    http.Response r;
    try {
      switch (metoda) {
        case 'POST':
          r = await _client.post(uri, headers: headere, body: corp).timeout(_timeout);
          break;
        case 'PUT':
          r = await _client.put(uri, headers: headere, body: corp).timeout(_timeout);
          break;
        case 'PATCH':
          r = await _client.patch(uri, headers: headere, body: corp).timeout(_timeout);
          break;
        case 'DELETE':
          r = await _client.delete(uri, headers: headere).timeout(_timeout);
          break;
        default:
          r = await _client.get(uri, headers: headere).timeout(_timeout);
      }
    } catch (_) {
      throw ApiException(
        'Nu mă pot conecta la server. Verifică dacă back-end-ul rulează.',
      );
    }

    final text = utf8.decode(r.bodyBytes);
    dynamic json;
    if (text.isNotEmpty) {
      try {
        json = jsonDecode(text);
      } catch (_) {
        json = null;
      }
    }

    if (r.statusCode == 401 && sesiuneActiva) {
      sesiuneActiva = false;
      laSesiuneExpirata?.call();
    }
    if (r.statusCode >= 400) {
      throw ApiException(_mesajEroare(json, r.statusCode), status: r.statusCode);
    }
    return json; // null pentru 204
  }

  static String _mesajEroare(dynamic json, int status) {
    if (json is Map && json['error'] is Map) {
      final err = json['error'] as Map;
      final mesaj = (err['message'] ?? 'Eroare').toString();
      final detalii = err['details'];
      if (detalii is List && detalii.isNotEmpty) {
        final linii = detalii
            .map((d) => d is Map ? (d['message'] ?? '').toString() : d.toString())
            .where((s) => s.isNotEmpty)
            .join('\n');
        return linii.isEmpty ? mesaj : linii;
      }
      return mesaj;
    }
    return 'Eroare de server ($status).';
  }

  static Future<dynamic> get(String path, {Map<String, String>? query}) =>
      _trimite('GET', path, query: query);
  static Future<dynamic> post(String path, Object body) =>
      _trimite('POST', path, body: body);
  static Future<dynamic> put(String path, Object body) =>
      _trimite('PUT', path, body: body);
  static Future<dynamic> patch(String path, Object body) =>
      _trimite('PATCH', path, body: body);
  static Future<void> delete(String path) async {
    await _trimite('DELETE', path);
  }
}
