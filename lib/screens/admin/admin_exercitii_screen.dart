import 'package:material_ui/material_ui.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/feedback.dart';
import '../../widgets/paginatie_bar.dart';
import 'admin_exercitiu_form.dart';

/// Tabel de exerciții cu paginare și acțiuni Adaugă / Editează / Șterge.
class AdminExercitiiScreen extends StatefulWidget {
  const AdminExercitiiScreen({super.key});

  @override
  State<AdminExercitiiScreen> createState() => _AdminExercitiiScreenState();
}

class _AdminExercitiiScreenState extends State<AdminExercitiiScreen> {
  static const _perPagina = 5;
  int _pagina = 0;

  int get _totalPagini {
    final n = mockExercitii.length;
    final p = (n + _perPagina - 1) ~/ _perPagina;
    return p < 1 ? 1 : p;
  }

  int _idNou() {
    var max = 0;
    for (final e in mockExercitii) {
      if (e.id > max) max = e.id;
    }
    return max + 1;
  }

  void _corecteazaPagina() {
    final ultima = _totalPagini - 1;
    if (_pagina > ultima) _pagina = ultima;
  }

  Future<void> _adauga() async {
    final nou = await showDialog<Exercitiu>(
      context: context,
      builder: (_) => AdminExercitiuForm(idNou: _idNou()),
    );
    if (nou != null && mounted) {
      setState(() => mockExercitii.add(nou));
      arataSucces(context, 'Exercițiul a fost adăugat.');
    }
  }

  Future<void> _editeaza(Exercitiu e) async {
    final modificat = await showDialog<Exercitiu>(
      context: context,
      builder: (_) => AdminExercitiuForm(exercitiu: e),
    );
    if (modificat != null && mounted) {
      final index = mockExercitii.indexWhere((x) => x.id == e.id);
      if (index >= 0) setState(() => mockExercitii[index] = modificat);
      arataSucces(context, 'Exercițiul a fost actualizat.');
    }
  }

  Future<void> _sterge(Exercitiu e) async {
    final ok = await confirma(
      context,
      titlu: 'Ștergi exercițiul?',
      mesaj: '„${e.titlu}” va fi eliminat din listă.',
    );
    if (ok && mounted) {
      setState(() {
        mockExercitii.removeWhere((x) => x.id == e.id);
        _corecteazaPagina();
      });
      arataSucces(context, 'Exercițiul a fost șters.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = mockExercitii.length;
    _corecteazaPagina();
    final start = _pagina * _perPagina;
    final end = start + _perPagina > total ? total : start + _perPagina;
    final pagina = start < end ? mockExercitii.sublist(start, end) : <Exercitiu>[];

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
          onSchimbat: (p) => setState(() => _pagina = p),
        ),
      ],
    );
  }
}
