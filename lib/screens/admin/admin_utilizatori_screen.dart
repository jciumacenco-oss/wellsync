import 'package:material_ui/material_ui.dart';
import '../../models/models.dart';
import '../../services/api.dart';
import '../../services/api_client.dart';
import '../../services/api_config.dart';
import '../../widgets/stari_incarcare.dart';
import '../../widgets/feedback.dart';
import '../../widgets/paginatie_bar.dart';

/// Tabel de utilizatori cu paginare pe server și ștergere (cu confirmare).
class AdminUtilizatoriScreen extends StatefulWidget {
  const AdminUtilizatoriScreen({super.key});

  @override
  State<AdminUtilizatoriScreen> createState() => _AdminUtilizatoriScreenState();
}

class _AdminUtilizatoriScreenState extends State<AdminUtilizatoriScreen> {
  static const _perPagina = 5;
  int _pagina = 0;
  List<Utilizator> _lista = [];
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
      var r = await Api.utilizatori(pagina: _pagina + 1, limit: _perPagina);
      if (r.elemente.isEmpty && _pagina > 0) {
        _pagina = r.totalPagini > 0 ? r.totalPagini - 1 : 0;
        r = await Api.utilizatori(pagina: _pagina + 1, limit: _perPagina);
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

  Future<void> _sterge(Utilizator u) async {
    if (u.id == utilizatorCurentId) {
      arataEroare(context, 'Nu poți șterge propriul cont din panoul de administrare.');
      return;
    }
    final ok = await confirma(
      context,
      titlu: 'Ștergi utilizatorul?',
      mesaj: '${u.nume} (${u.email}) și datele lui vor fi șterse definitiv.',
    );
    if (!ok || !mounted) return;
    try {
      await Api.stergeUtilizator(u.id);
      if (!mounted) return;
      arataSucces(context, 'Utilizatorul a fost șters.');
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
                        label: Text(u.id == utilizatorCurentId ? 'Administrator' : 'Utilizator'))),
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
