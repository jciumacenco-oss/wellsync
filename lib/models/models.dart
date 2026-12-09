// lib/models/models.dart
//
// Echivalentul types/index.ts din exemplul laboratorului — câte o clasă
// Dart pentru fiecare entitate definită la Laboratorul 3 (Design bază de
// date). Fiecare atribut din schema bazei de date apare aici ca field.

class Utilizator {
  final int id;
  final String nume;
  final String email;
  final String parolaHash;
  final int? varsta;
  final String? oraCulcareImplicita;
  final String? oraTrezireImplicita;
  final bool? notificariActivate;
  final String dataInregistrare;
  final String rol; // 'client' sau 'admin'

  Utilizator({
    required this.id,
    required this.nume,
    required this.email,
    required this.parolaHash,
    this.varsta,
    this.oraCulcareImplicita,
    this.oraTrezireImplicita,
    this.notificariActivate,
    required this.dataInregistrare,
    this.rol = 'client',
  });
}

class InregistrareStare {
  final int id;
  final int idUtilizator;
  final String data;
  final int scorStare; // 1-5
  final String? notaText;
  final double? scorSentiment; // rezultat NLP

  InregistrareStare({
    required this.id,
    required this.idUtilizator,
    required this.data,
    required this.scorStare,
    this.notaText,
    this.scorSentiment,
  });
}

class SesiuneSomn {
  final int id;
  final int idUtilizator;
  final String data;
  final String oraIntrare;
  final String oraIesire;
  final double durataOre;

  SesiuneSomn({
    required this.id,
    required this.idUtilizator,
    required this.data,
    required this.oraIntrare,
    required this.oraIesire,
    required this.durataOre,
  });
}

class ObiceiZilnic {
  final int id;
  final int idUtilizator;
  final String data;
  final int? pasi;
  final int? minuteActivitate;
  final double? timpTelefonOre;
  final int? pahareApa;
  final String? interactiuneSociala; // "putin" | "mediu" | "mult"
  final int? wellbeingScore;

  ObiceiZilnic({
    required this.id,
    required this.idUtilizator,
    required this.data,
    this.pasi,
    this.minuteActivitate,
    this.timpTelefonOre,
    this.pahareApa,
    this.interactiuneSociala,
    this.wellbeingScore,
  });
}

class PerioadaAcademica {
  final int id;
  final int idUtilizator;
  final String nume;
  final String dataInceput;
  final String dataSfarsit;

  PerioadaAcademica({
    required this.id,
    required this.idUtilizator,
    required this.nume,
    required this.dataInceput,
    required this.dataSfarsit,
  });
}

class InsightCorelatie {
  final int id;
  final int idUtilizator;
  final String dataGenerare;
  final String tipInsight;
  final String textInsight;

  InsightCorelatie({
    required this.id,
    required this.idUtilizator,
    required this.dataGenerare,
    required this.tipInsight,
    required this.textInsight,
  });
}

class Exercitiu {
  final int id;
  final String titlu;
  final String descriere;
  final int durataMinute;
  final String? categorie;

  Exercitiu({
    required this.id,
    required this.titlu,
    required this.descriere,
    required this.durataMinute,
    this.categorie,
  });
}

class ResursaAjutor {
  final int id;
  final String titlu;
  final String? descriere;
  final String tip;
  final String? contact;

  ResursaAjutor({
    required this.id,
    required this.titlu,
    this.descriere,
    required this.tip,
    this.contact,
  });
}
