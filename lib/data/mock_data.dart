import '../models/models.dart';

/// Toate datele sunt mock (false), folosind exact atributele din Laboratorul 3.
/// În Laboratorul 7 ele vor fi înlocuite cu date din backend.

final Utilizator mockUtilizator = Utilizator(
  id: 1,
  nume: 'Evgheni Ciumacenco',
  email: 'evgheni@wellsync.test',
  parolaHash: '********',
  varsta: 21,
  oraCulcareImplicita: '23:00',
  oraTrezireImplicita: '07:00',
  notificariActivate: true,
  dataInregistrare: '2026-09-06',
);

/// Lista utilizatorilor, folosită doar în panoul de administrare.
final List<Utilizator> mockUtilizatori = [
  mockUtilizator,
  Utilizator(id: 2, nume: 'Maria Popescu', email: 'maria@wellsync.test', parolaHash: '********', dataInregistrare: '2026-10-02'),
  Utilizator(id: 3, nume: 'Andrei Rusu', email: 'andrei@wellsync.test', parolaHash: '********', varsta: 22, dataInregistrare: '2026-10-11'),
  Utilizator(id: 4, nume: 'Elena Munteanu', email: 'elena@wellsync.test', parolaHash: '********', dataInregistrare: '2026-10-19'),
  Utilizator(id: 5, nume: 'Ion Cebotari', email: 'ion@wellsync.test', parolaHash: '********', varsta: 20, dataInregistrare: '2026-11-03'),
  Utilizator(id: 6, nume: 'Ana Lungu', email: 'ana@wellsync.test', parolaHash: '********', dataInregistrare: '2026-11-14'),
  Utilizator(id: 7, nume: 'Vlad Ceban', email: 'vlad@wellsync.test', parolaHash: '********', varsta: 23, dataInregistrare: '2026-11-27'),
];

final List<InregistrareStare> mockInregistrari = [
  InregistrareStare(id: 1, idUtilizator: 1, data: '2026-12-04', scorStare: 4, notaText: 'Am dormit bine și am terminat laboratorul la timp.', scorSentiment: 0.72),
  InregistrareStare(id: 2, idUtilizator: 1, data: '2026-12-03', scorStare: 2, notaText: 'Zi grea, multe de recuperat înainte de sesiune.', scorSentiment: -0.45),
  InregistrareStare(id: 3, idUtilizator: 1, data: '2026-12-02', scorStare: 3, notaText: null, scorSentiment: null),
  InregistrareStare(id: 4, idUtilizator: 1, data: '2026-12-01', scorStare: 5, notaText: 'Plimbare lungă și o discuție plăcută cu colegii.', scorSentiment: 0.91),
  InregistrareStare(id: 5, idUtilizator: 1, data: '2026-11-30', scorStare: 1, notaText: 'M-am culcat foarte târziu și m-am simțit epuizat toată ziua.', scorSentiment: -0.83),
  InregistrareStare(id: 6, idUtilizator: 1, data: '2026-11-29', scorStare: 4, notaText: 'Weekend liniștit, mi-am revenit.', scorSentiment: 0.58),
];

/// Obiceiurile de azi (activitate, telefon, hidratare, social, wellbeing).
final ObiceiZilnic mockObiceiAzi = ObiceiZilnic(
  id: 1,
  idUtilizator: 1,
  data: '2026-12-05',
  pasi: 6240,
  minuteActivitate: 48,
  timpTelefonOre: 3.2,
  pahareApa: 5,
  interactiuneSociala: 'mediu',
  wellbeingScore: 72,
);

final SesiuneSomn mockSomn = SesiuneSomn(
  id: 1,
  idUtilizator: 1,
  data: '2026-12-05',
  oraIntrare: '23:10',
  oraIesire: '06:50',
  durataOre: 7.7,
);

/// Insight de exemplu (în aplicația reală va fi generat de motorul de corelații).
final InsightCorelatie mockInsight = InsightCorelatie(
  id: 1,
  idUtilizator: 1,
  dataGenerare: '2026-12-05',
  tipInsight: 'somn-stare',
  textInsight: 'Exemplu: în zilele în care dormi peste 7 ore, starea ta tinde să fie mai bună.',
);

const List<String> categoriiExercitii = ['Respirație', 'Mindfulness', 'Mișcare', 'Relaxare', 'Scriere'];

/// Listă mutabilă: panoul de administrare o poate modifica (adăugare/editare/ștergere).
final List<Exercitiu> mockExercitii = [
  Exercitiu(id: 1, titlu: 'Respirație 4-7-8', descriere: 'Inspiră pe nas 4 secunde, ține aerul 7 secunde, expiră lent pe gură 8 secunde. Repetă de 4 ori, într-un ritm confortabil.', durataMinute: 5, categorie: 'Respirație'),
  Exercitiu(id: 2, titlu: 'Respirație pătrată', descriere: 'Inspiră 4 secunde, ține 4, expiră 4, ține 4. Imaginează-ți că urmărești laturile unui pătrat.', durataMinute: 4, categorie: 'Respirație'),
  Exercitiu(id: 3, titlu: 'Scanare corporală', descriere: 'Mută atenția lent de la picioare spre cap, observând fiecare zonă a corpului fără să o judeci.', durataMinute: 10, categorie: 'Mindfulness'),
  Exercitiu(id: 4, titlu: 'Mindfulness de 5 minute', descriere: 'Stai confortabil și observă senzațiile, sunetele și gândurile care apar, fără a încerca să le schimbi.', durataMinute: 5, categorie: 'Mindfulness'),
  Exercitiu(id: 5, titlu: 'Plimbare conștientă', descriere: 'Mergi în ritm lent și observă pașii, respirația și mediul din jur. Lasă telefonul în buzunar.', durataMinute: 15, categorie: 'Mișcare'),
  Exercitiu(id: 6, titlu: 'Întinderi ușoare', descriere: 'Câteva întinderi blânde pentru gât, umeri și spate, pentru a elibera tensiunea acumulată la birou.', durataMinute: 8, categorie: 'Mișcare'),
  Exercitiu(id: 7, titlu: 'Relaxare musculară progresivă', descriere: 'Încordează câte un grup de mușchi timp de câteva secunde, apoi relaxează-l complet, de la picioare spre față.', durataMinute: 12, categorie: 'Relaxare'),
  Exercitiu(id: 8, titlu: 'Jurnal de recunoștință', descriere: 'Notează trei lucruri mărunte pentru care ești recunoscător azi.', durataMinute: 6, categorie: 'Scriere'),
];

/// Contactele sunt exemple. Înainte de lansare trebuie înlocuite cu servicii reale, verificate.
final List<ResursaAjutor> mockResurse = [
  ResursaAjutor(id: 1, titlu: 'Urgențe', descriere: 'Dacă ești în pericol imediat sau cineva e în pericol.', tip: 'urgenta', contact: '112'),
  ResursaAjutor(id: 2, titlu: 'Linie de sprijin emoțional (exemplu)', descriere: 'Discuție confidențială cu un consilier. Număr de completat și verificat.', tip: 'telefon', contact: 'de completat'),
  ResursaAjutor(id: 3, titlu: 'Consiliere psihologică universitară (exemplu)', descriere: 'Serviciu de consiliere pentru studenți. Date de contact de completat.', tip: 'consiliere', contact: 'de completat'),
  ResursaAjutor(id: 4, titlu: 'Articole despre somn și stres (exemplu)', descriere: 'Materiale informative generale. Legătură de completat.', tip: 'articol', contact: 'de completat'),
];
