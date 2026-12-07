import 'package:material_ui/material_ui.dart';
import '../../models/constante.dart';
import '../../services/api.dart';
import '../../services/api_client.dart';
import '../../widgets/stari_incarcare.dart';

/// Panoul de control: statistici citite din API (câmpul meta.total al listelor).
class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  List<(IconData, String, int)> _stat = [];
  Map<String, int> _perCategorie = {};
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
      final n = await Future.wait<int>([
        Api.total('/exercitii'),
        Api.total('/utilizatori'),
        Api.total('/inregistrari'),
        Api.total('/resurse'),
      ]);
      final exercitii = await Api.exercitii(limit: 100);
      final categorii = <String, int>{
        for (final c in categoriiExercitii)
          c: exercitii.elemente.where((e) => e.categorie == c).length,
      };
      if (!mounted) return;
      setState(() {
        _stat = [
          (Icons.self_improvement, 'Exerciții', n[0]),
          (Icons.people_outline, 'Utilizatori', n[1]),
          (Icons.edit_note, 'Check-in-uri', n[2]),
          (Icons.support_agent, 'Resurse ajutor', n[3]),
        ];
        _perCategorie = categorii;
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

  @override
  Widget build(BuildContext context) {
    if (_incarca) return const StareIncarcare();
    if (_eroare != null) return StareEroare(mesaj: _eroare!, onRetry: _incarcare);
    final stat = _stat;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(builder: (context, c) {
            final coloane = c.maxWidth >= 700 ? 4 : 2;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: stat.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: coloane,
                mainAxisExtent: 130,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (_, i) {
                final s = stat[i];
                return Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(s.$1, color: const Color(0xFF7F77DD)),
                        const SizedBox(height: 6),
                        Text('${s.$3}',
                            style: const TextStyle(
                                fontSize: 26, fontWeight: FontWeight.bold)),
                        Text(s.$2),
                      ],
                    ),
                  ),
                );
              },
            );
          }),
          const SizedBox(height: 20),
          const Text('Exerciții pe categorii',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (final cat in categoriiExercitii)
                  ListTile(
                    dense: true,
                    title: Text(cat),
                    trailing: Text(
                      '${_perCategorie[cat] ?? 0}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
