import 'package:material_ui/material_ui.dart';

/// Funcții ajutătoare pentru afișarea scorului de stare (1-5).

String emojiStare(int scor) {
  switch (scor) {
    case 1:
      return '😞';
    case 2:
      return '🙁';
    case 3:
      return '😐';
    case 4:
      return '🙂';
    default:
      return '😄';
  }
}

String etichetaStare(int scor) {
  switch (scor) {
    case 1:
      return 'Foarte scăzută';
    case 2:
      return 'Scăzută';
    case 3:
      return 'Neutră';
    case 4:
      return 'Bună';
    default:
      return 'Foarte bună';
  }
}

/// Culorile din paleta proiectului: coral (atenție), violet (neutru), salvie (bine).
Color culoareStare(int scor) {
  if (scor <= 2) return const Color(0xFFE0836F);
  if (scor == 3) return const Color(0xFF7F77DD);
  return const Color(0xFF7FB77E);
}

/// Transformă scorul de sentiment (-1..1) într-o etichetă text.
String etichetaSentiment(double? sentiment) {
  if (sentiment == null) return 'Neanalizat';
  if (sentiment > 0.25) return 'Ton pozitiv';
  if (sentiment < -0.25) return 'Ton negativ';
  return 'Ton neutru';
}

String dataAzi() {
  final n = DateTime.now();
  final luna = n.month.toString().padLeft(2, '0');
  final zi = n.day.toString().padLeft(2, '0');
  return '${n.year}-$luna-$zi';
}
