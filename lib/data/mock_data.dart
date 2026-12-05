import '../models/models.dart';

/// Date mock (false) pentru entitatea principală InregistrareStare.
/// Proprietățile corespund exact cu schema din Laboratorul 3:
/// id, idUtilizator, data, scorStare (1-5), notaText (opțional),
/// scorSentiment (opțional, rezultat NLP între -1 și 1).
/// În Laboratorul 6 lista aceasta va fi înlocuită cu date din baza de date.
final List<InregistrareStare> mockInregistrari = [
  InregistrareStare(
    id: 1,
    idUtilizator: 1,
    data: '2026-12-04',
    scorStare: 4,
    notaText: 'Am dormit bine și am terminat laboratorul la timp.',
    scorSentiment: 0.72,
  ),
  InregistrareStare(
    id: 2,
    idUtilizator: 1,
    data: '2026-12-03',
    scorStare: 2,
    notaText: 'Zi grea, multe de recuperat înainte de sesiune.',
    scorSentiment: -0.45,
  ),
  InregistrareStare(
    id: 3,
    idUtilizator: 1,
    data: '2026-12-02',
    scorStare: 3,
    notaText: null,
    scorSentiment: null,
  ),
  InregistrareStare(
    id: 4,
    idUtilizator: 1,
    data: '2026-12-01',
    scorStare: 5,
    notaText: 'Plimbare lungă și o discuție plăcută cu colegii.',
    scorSentiment: 0.91,
  ),
  InregistrareStare(
    id: 5,
    idUtilizator: 1,
    data: '2026-11-30',
    scorStare: 1,
    notaText: 'M-am culcat foarte târziu și m-am simțit epuizat toată ziua.',
    scorSentiment: -0.83,
  ),
  InregistrareStare(
    id: 6,
    idUtilizator: 1,
    data: '2026-11-29',
    scorStare: 4,
    notaText: 'Weekend liniștit, mi-am revenit.',
    scorSentiment: 0.58,
  ),
];
