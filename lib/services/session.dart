import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/models.dart';
import 'api.dart';
import 'api_client.dart';

/// Sesiunea utilizatorului logat. Token-ul JWT se păstrează în stocarea securizată
/// (Android Keystore / iOS Keychain), nu în fișiere obișnuite sau în cod.
class Session {
  static const _cheie = 'wellsync_token';
  static const _stocare = FlutterSecureStorage();

  static Utilizator? utilizator;

  static bool get autentificat => utilizator != null;
  static bool get esteAdmin => utilizator?.rol == 'admin';

  /// Salvează sesiunea după login / înregistrare.
  static Future<void> porneste(Sesiune s) async {
    utilizator = s.utilizator;
    ApiClient.token = s.token;
    ApiClient.sesiuneActiva = true;
    try {
      await _stocare.write(key: _cheie, value: s.token);
    } catch (_) {
      // dacă stocarea nu e disponibilă, sesiunea rămâne valabilă doar cât rulează aplicația
    }
  }

  /// La pornire: dacă există un token salvat, verifică-l la server (GET /auth/me).
  static Future<bool> restaureaza() async {
    String? token;
    try {
      token = await _stocare.read(key: _cheie);
    } catch (_) {
      return false;
    }
    if (token == null) return false;
    ApiClient.token = token;
    try {
      utilizator = await Api.eu();
      ApiClient.sesiuneActiva = true;
      return true;
    } on ApiException catch (e) {
      ApiClient.token = null;
      if (e.status == 401) await _sterge(); // token expirat sau invalid
      return false;
    }
  }

  /// Ieșire din cont: șterge token-ul de pe dispozitiv.
  static Future<void> iesire() async {
    utilizator = null;
    ApiClient.token = null;
    ApiClient.sesiuneActiva = false;
    await _sterge();
  }

  static Future<void> _sterge() async {
    try {
      await _stocare.delete(key: _cheie);
    } catch (_) {}
  }
}

/// Id-ul utilizatorului logat (folosit de ecranele care cer datele lui).
int get utilizatorCurentId => Session.utilizator!.id;
