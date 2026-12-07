import 'package:material_ui/material_ui.dart';
import '../../models/models.dart';
import '../../services/api.dart';
import '../../services/api_client.dart';
import '../../widgets/stari_incarcare.dart';
import '../../widgets/feedback.dart';
import '../../widgets/paginatie_bar.dart';
import 'admin_exercitiu_form.dart';

/// Tabel de exerciții cu paginare pe server (?page=&limit=) și acțiuni
/// Adaugă / Editează / Șterge, toate prin API.
class AdminExercitiiScreen extends StatefulWidget {
  const AdminExercitiiScreen({super.key});

  @override
  State<AdminExercitiiScreen> createState() => _AdminExercitiiScreenState();
}

class _AdminExercitiiScreenState extends State<AdminExercitiiScreen> {
  static const _perPagina = 5;
  int _pagina = 0; // 0-based în interfață; serverul numără de la 1
  List<Exercitiu> _lista = [];
  int _total = 0;
  int _totalPagini = 1;
  bool _incarca = true;
  String? _eroare;

  @override
  void initState() {
    super.initState();
    _incarcare();
  }

  Future<void> _incarcare() async {
    setState(() {
      _incarca = true;
      _eroare = null;
    });
    try {
      var r = await Api.exercitii(pagina: _pagina + 1, limit: _perPagina);
      // dacă am șters ultimul element de pe ultima pagină, mergem la pagina anterioară
      if (r.elemente.isEmpty && _pagina > 0) {
        _pagina = r.totalPagini > 0 ? r.totalPagini - 1 : 0;
        r = await Api.exercitii(pagina: _pagina + 1, limit: _perPagina);
      }
      if (!mounted) return;
      setState(() {
        _lista = r.elemente;
        _total = r.total;
        _totalPagini = r.totalPagini < 1 ? 1 : r.totalPagini;
        _incarca = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _eroare = e.mesaj;
        _incarca = false;
      });
    }
  }

  Future<void> _adauga() async {
    final nou = await showDialog<Exercitiu>(
      context: context,
      builder: (_) => const AdminExercitiuForm(),
    );
    if (nou != null && mounted) {
      arataSucces(context, 'Exercițiul a fost adăugat.');
      _incarcare();
    }
  }

  Future<void> _editeaza(Exercitiu e) async {
    final modificat = await showDialog<Exercitiu>(
      context: context,
      builder: (_) => AdminExercitiuForm(exercitiu: e),
    );
    if (modificat != null && mounted) {
      arataSucces(context, 'Exercițiul a fost actualizat.');
      _incarcare();
    }
  }

  Future<void> _sterge(Exercitiu e) async {
    final ok = await confirma(
      context,
      titlu: 'Ștergi exercițiul?',
      mesaj: '„${e.titlu}” va fi eliminat definitiv din baza de date.',
    );
    if (!ok || !mounted) return;
    try {
      await Api.stergeExercitiu(e.id);
      if (!mounted) return;
      arataSucces(context, 'Exercițiul a fost șters.');
      _incarcare();
    } on ApiException catch (ex) {
      if (mounted) arataEroare(context, ex.mesaj);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_incarca && _lista.isEmpty) return const StareIncarcare();
    if (_eroare != null) return StareEroare(mesaj: _eroare!, onRetry: _incarcare);
    final total = _total;
    final pagina = _lista;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Total: $total exerciții',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            FilledButton.icon(
              onPressed: _adauga,
              icon: const Icon(Icons.add),
              label: const Text('Adaugă'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Acțiuni')),
                DataColumn(label: Text('ID')),
                DataColumn(label: Text('Titlu')),
                DataColumn(label: Text('Categorie')),
                DataColumn(label: Text('Durată')),
              ],
              rows: [
                for (final e in pagina)
                  DataRow(cells: [
                    DataCell(Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Editează',
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _editeaza(e),
                        ),
                        IconButton(
                          tooltip: 'Șterge',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _sterge(e),
                        ),
                      ],
                    )),
                    DataCell(Text('${e.id}')),
                    DataCell(Text(e.titlu)),
                    DataCell(Chip(label: Text(e.categorie ?? '-'))),
                    DataCell(Text('${e.durataMinute} min')),
                  ]),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        PaginatieBar(
          pagina: _pagina,
          totalPagini: _totalPagini,
          onSchimbat: (p) {
            _pagina = p;
            _incarcare();
          },
        ),
      ],
    );
  }
}
