// Validatori reutilizabili pentru formulare. Returnează mesajul de eroare
// afișat sub câmp sau null dacă valoarea este corectă.

String? valideazaObligatoriu(String? v, String camp) {
  if (v == null || v.trim().isEmpty) return '$camp este obligatoriu.';
  return null;
}

String? valideazaNume(String? v) {
  final t = (v ?? '').trim();
  if (t.isEmpty) return 'Introdu numele.';
  if (t.length < 2) return 'Numele este prea scurt.';
  return null;
}

String? valideazaEmail(String? v) {
  final t = (v ?? '').trim();
  if (t.isEmpty) return 'Introdu adresa de e-mail.';
  final re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  if (!re.hasMatch(t)) return 'E-mail invalid.';
  return null;
}

String? valideazaParola(String? v) {
  final t = v ?? '';
  if (t.isEmpty) return 'Introdu parola.';
  if (t.length < 8) return 'Parola este prea scurtă (minim 8 caractere).';
  return null;
}

String? valideazaLungimeMinima(String? v, int minim, String camp) {
  final t = (v ?? '').trim();
  if (t.isEmpty) return '$camp este obligatoriu.';
  if (t.length < minim) return '$camp trebuie să aibă cel puțin $minim caractere.';
  return null;
}
