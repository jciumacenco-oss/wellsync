import 'package:flutter/foundation.dart' show kIsWeb;

/// Adresa serverului:
///  - Chrome (Flutter web): http://localhost:3000
///  - Android Emulator:     http://10.0.2.2:3000 (10.0.2.2 = calculatorul gazdă)
///  - Telefon real:         flutter run --dart-define=API_URL=http://IP-UL-PC-ULUI:3000
const String _urlDinComanda = String.fromEnvironment('API_URL');

String get apiBaseUrl {
  if (_urlDinComanda.isNotEmpty) return _urlDinComanda;
  return kIsWeb ? 'http://localhost:3000' : 'http://10.0.2.2:3000';
}
