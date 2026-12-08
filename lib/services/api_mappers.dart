import '../models/models.dart';

/// Transformă JSON-ul primit de la API în obiectele din models.dart.

String? _ora(dynamic v) {
  if (v == null) return null;
  final s = v.toString();
  return s.length >= 5 ? s.substring(0, 5) : s; // "23:00:00" -> "23:00"
}

String _data(dynamic v) {
  final s = v.toString();
  return s.length >= 10 ? s.substring(0, 10) : s; // "2026-12-04T..." -> "2026-12-04"
}

double? _real(dynamic v) => v == null ? null : (v as num).toDouble();

Exercitiu exercitiuDinJson(Map<String, dynamic> j) => Exercitiu(
      id: j['id'] as int,
      titlu: j['titlu'] as String,
      descriere: j['descriere'] as String,
      durataMinute: j['durataMinute'] as int,
      categorie: j['categorie'] as String?,
    );

ResursaAjutor resursaDinJson(Map<String, dynamic> j) => ResursaAjutor(
      id: j['id'] as int,
      titlu: j['titlu'] as String,
      descriere: j['descriere'] as String?,
      tip: j['tip'] as String,
      contact: j['contact'] as String?,
    );

Utilizator utilizatorDinJson(Map<String, dynamic> j) => Utilizator(
      id: j['id'] as int,
      nume: j['nume'] as String,
      email: j['email'] as String,
      parolaHash: '', // API-ul nu trimite niciodată parola
      varsta: j['varsta'] as int?,
      oraCulcareImplicita: _ora(j['oraCulcareImplicita']),
      oraTrezireImplicita: _ora(j['oraTrezireImplicita']),
      notificariActivate: j['notificariActivate'] as bool?,
      dataInregistrare: _data(j['dataInregistrare']),
      rol: (j['rol'] as String?) ?? 'client',
    );

InregistrareStare inregistrareDinJson(Map<String, dynamic> j) => InregistrareStare(
      id: j['id'] as int,
      idUtilizator: j['idUtilizator'] as int,
      data: _data(j['data']),
      scorStare: j['scorStare'] as int,
      notaText: j['notaText'] as String?,
      scorSentiment: _real(j['scorSentiment']),
    );

ObiceiZilnic obiceiDinJson(Map<String, dynamic> j) => ObiceiZilnic(
      id: j['id'] as int,
      idUtilizator: j['idUtilizator'] as int,
      data: _data(j['data']),
      pasi: j['pasi'] as int?,
      minuteActivitate: j['minuteActivitate'] as int?,
      timpTelefonOre: _real(j['timpTelefonOre']),
      pahareApa: j['pahareApa'] as int?,
      interactiuneSociala: j['interactiuneSociala'] as String?,
      wellbeingScore: j['wellbeingScore'] as int?,
    );

SesiuneSomn somnDinJson(Map<String, dynamic> j) => SesiuneSomn(
      id: j['id'] as int,
      idUtilizator: j['idUtilizator'] as int,
      data: _data(j['data']),
      oraIntrare: _ora(j['oraIntrare']) ?? '',
      oraIesire: _ora(j['oraIesire']) ?? '',
      durataOre: (j['durataOre'] as num).toDouble(),
    );

InsightCorelatie insightDinJson(Map<String, dynamic> j) => InsightCorelatie(
      id: j['id'] as int,
      idUtilizator: j['idUtilizator'] as int,
      dataGenerare: _data(j['dataGenerare']),
      tipInsight: j['tipInsight'] as String,
      textInsight: j['textInsight'] as String,
    );
