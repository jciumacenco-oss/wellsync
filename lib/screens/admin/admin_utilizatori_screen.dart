import 'package:material_ui/material_ui.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/feedback.dart';
import '../../widgets/paginatie_bar.dart';

/// Tabel de utilizatori cu paginare și ștergere (cu confirmare).
class AdminUtilizatoriScreen extends StatefulWidget {
  const AdminUtilizatoriScreen({super.key});

  @override
  State<AdminUtilizatoriScreen> createState() => _AdminUtilizatoriScreenState();
}

class _AdminUtilizatoriScreenState extends State<AdminUtilizatoriScreen> {
  static const _perPagina = 5;
  int _pagina = 0;

  int get _totalPagini {
    final n = mockUtilizatori.length;
    final p = (n + _perPagina - 1) ~/ _perPagina;
    return p < 1 ? 1 : p;
  }

  Future<void> _sterge(Utilizator u) async {
    if (u.id == mockUtilizator.id) {
      arataEroare(context, 'Nu poți șterge propriul cont din panoul de administrare.');
      return;
    }
    final ok = await confirma(
      context,
      titlu: 'Ștergi utilizatorul?',
      mesaj: '${u.nume} (${u.email}) va fi eliminat din listă.',
    );
    if (ok && mounted) {
      setState(() {
        mockUtilizatori.removeWhere((x) => x.id == u.id);
        final ultima = _totalPagini - 1;
        if (_pagina > ultima) _pagina = ultima;
      });
      arataSucces(context, 'Utilizatorul a fost șters.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = mockUtilizatori.length;
    final ultima = _totalPagini - 1;
    if (_pagina > ultima) _pagina = ultima;
    final start = _pagina * _perPagina;
    final end = start + _perPagina > total ? total : start + _perPagina;
    final pagina = start < end ? mockUtilizatori.sublist(start, end) : <Utilizator>[];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Total: $total utilizatori',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Card(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Acțiuni')),
                DataColumn(label: Text('ID')),
                DataColumn(label: Text('Nume')),
                DataColumn(label: Text('E-mail')),
                DataColumn(label: Text('Înregistrat')),
                DataColumn(label: Text('Rol')),
              ],
              rows: [
                for (final u in pagina)
                  DataRow(cells: [
                    DataCell(IconButton(
                      tooltip: 'Șterge',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _sterge(u),
                    )),
                    DataCell(Text('${u.id}')),
                    DataCell(Text(u.nume)),
                    DataCell(Text(u.email)),
                    DataCell(Text(u.dataInregistrare)),
                    DataCell(Chip(
                        label: Text(u.id == mockUtilizator.id ? 'Administrator' : 'Utilizator'))),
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
