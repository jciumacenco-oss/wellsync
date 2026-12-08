import '../models/models.dart';
import 'api_client.dart';
import 'api_mappers.dart';

/// Rezultatul unui login / al unei înregistrări reușite.
class Sesiune {
  final String token;
  final Utilizator utilizator;
  Sesiune(this.token, this.utilizator);
}

/// Un rezultat paginat: elementele paginii + informații despre paginare.
class PageResult<T> {
  final List<T> elemente;
  final int total;
  final int pagina; // începe de la 1
  final int totalPagini;

  PageResult(this.elemente, this.total, this.pagina, this.totalPagini);
}

/// Toate apelurile către back-end, într-un singur loc.
/// Ecranele folosesc doar această clasă, nu știu de HTTP sau de JSON.
class Api {
  static PageResult<T> _pagina<T>(dynamic json, T Function(Map<String, dynamic>) map) {
    final data = (json['data'] as List).map((e) => map(e as Map<String, dynamic>)).toList();
    final meta = json['meta'] as Map<String, dynamic>;
    return PageResult<T>(
      data,
      meta['total'] as int,
      meta['page'] as int,
      meta['totalPages'] as int,
    );
  }

  // ---------- Autentificare ----------
  static Sesiune _sesiune(dynamic json) => Sesiune(
        json['token'] as String,
        utilizatorDinJson(json['utilizator'] as Map<String, dynamic>),
      );

  static Future<Sesiune> login(String email, String parola) async =>
      _sesiune(await ApiClient.post('/auth/login', {'email': email, 'parola': parola}));

  static Future<Sesiune> register(String nume, String email, String parola) async =>
      _sesiune(await ApiClient.post('/auth/register', {
        'nume': nume,
        'email': email,
        'parola': parola,
      }));

  static Future<Utilizator> eu() async =>
      utilizatorDinJson(await ApiClient.get('/auth/me'));

  // ---------- Exerciții ----------
  static Future<PageResult<Exercitiu>> exercitii({
    int pagina = 1,
    int limit = 100,
    String? categorie,
  }) async {
    final json = await ApiClient.get('/exercitii', query: {
      'page': '$pagina',
      'limit': '$limit',
      'sort': 'id',
      'categorie': ?categorie,
    });
    return _pagina(json, exercitiuDinJson);
  }

  static Map<String, Object?> _corpExercitiu(Exercitiu e) => {
        'titlu': e.titlu,
        'descriere': e.descriere,
        'durataMinute': e.durataMinute,
        'categorie': e.categorie,
      };

  static Future<Exercitiu> creeazaExercitiu(Exercitiu e) async =>
      exercitiuDinJson(await ApiClient.post('/exercitii', _corpExercitiu(e)));

  static Future<Exercitiu> modificaExercitiu(Exercitiu e) async =>
      exercitiuDinJson(await ApiClient.put('/exercitii/${e.id}', _corpExercitiu(e)));

  static Future<void> stergeExercitiu(int id) => ApiClient.delete('/exercitii/$id');

  // ---------- Resurse ----------
  static Future<List<ResursaAjutor>> resurse() async {
    final json = await ApiClient.get('/resurse', query: {'limit': '100'});
    return _pagina(json, resursaDinJson).elemente;
  }

  // ---------- Utilizatori ----------
  static Future<Utilizator> utilizator(int id) async =>
      utilizatorDinJson(await ApiClient.get('/utilizatori/$id'));

  static Future<PageResult<Utilizator>> utilizatori({int pagina = 1, int limit = 5}) async {
    final json = await ApiClient.get('/utilizatori', query: {'page': '$pagina', 'limit': '$limit'});
    return _pagina(json, utilizatorDinJson);
  }

  static Future<Utilizator> modificaSetari(
    int id, {
    required bool notificari,
    required String oraCulcare,
    required String oraTrezire,
  }) async =>
      utilizatorDinJson(await ApiClient.patch('/utilizatori/$id', {
        'notificariActivate': notificari,
        'oraCulcareImplicita': oraCulcare,
        'oraTrezireImplicita': oraTrezire,
      }));

  static Future<void> stergeUtilizator(int id) => ApiClient.delete('/utilizatori/$id');

  // ---------- Check-in-uri ----------
  static Future<PageResult<InregistrareStare>> inregistrari(int idUtilizator, {int limit = 100}) async {
    final json = await ApiClient.get('/inregistrari', query: {
      'idUtilizator': '$idUtilizator',
      'limit': '$limit',
    });
    return _pagina(json, inregistrareDinJson);
  }

  /// Endpoint cu relație: /utilizatori/:id/inregistrari
  static Future<PageResult<InregistrareStare>> inregistrariUtilizator(int idUtilizator, {int limit = 3}) async {
    final json = await ApiClient.get('/utilizatori/$idUtilizator/inregistrari', query: {'limit': '$limit'});
    return _pagina(json, inregistrareDinJson);
  }

  static Future<InregistrareStare> creeazaInregistrare(InregistrareStare i) async =>
      inregistrareDinJson(await ApiClient.post('/inregistrari', {
        'idUtilizator': i.idUtilizator,
        'data': i.data,
        'scorStare': i.scorStare,
        'notaText': i.notaText,
      }));

  // ---------- Obiceiuri, somn, insight (cele mai recente) ----------
  static Future<ObiceiZilnic?> obiceiuriRecente(int idUtilizator) async {
    final r = _pagina(
      await ApiClient.get('/obiceiuri', query: {'idUtilizator': '$idUtilizator', 'limit': '1'}),
      obiceiDinJson,
    );
    return r.elemente.isEmpty ? null : r.elemente.first;
  }

  static Future<SesiuneSomn?> somnRecent(int idUtilizator) async {
    final r = _pagina(
      await ApiClient.get('/sesiuni-somn', query: {'idUtilizator': '$idUtilizator', 'limit': '1'}),
      somnDinJson,
    );
    return r.elemente.isEmpty ? null : r.elemente.first;
  }

  static Future<InsightCorelatie?> insightRecent(int idUtilizator) async {
    final r = _pagina(
      await ApiClient.get('/insighturi', query: {'idUtilizator': '$idUtilizator', 'limit': '1'}),
      insightDinJson,
    );
    return r.elemente.isEmpty ? null : r.elemente.first;
  }

  /// Numărul total de elemente dintr-o listă (folosit în panoul de administrare).
  static Future<int> total(String path) async {
    final json = await ApiClient.get(path, query: {'limit': '1'});
    return (json['meta'] as Map<String, dynamic>)['total'] as int;
  }
}
