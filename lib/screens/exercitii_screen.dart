import 'package:material_ui/material_ui.dart';
import '../models/constante.dart';
import '../models/models.dart';
import '../services/api.dart';
import '../services/api_client.dart';
import '../widgets/stari_incarcare.dart';
import 'exercitiu_detail_screen.dart';

/// A doua listă principală: exercițiile de relaxare, cu filtru pe categorii.
/// Lista se citește din API (GET /exercitii?categorie=...), deci modificările
/// făcute din panoul de administrare apar aici după reîncărcare.
class ExercitiiScreen extends StatefulWidget {
  const ExercitiiScreen({super.key});

  @override
  State<ExercitiiScreen> createState() => _ExercitiiScreenState();
}

class _ExercitiiScreenState extends State<ExercitiiScreen> {
  String? _categorie; // null = toate
  List<Exercitiu> _lista = [];
  int _total = 0;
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
      final r = await Api.exercitii(categorie: _categorie);
      if (!mounted) return;
      setState(() {
        _lista = r.elemente;
        _total = r.total;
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

  void _alege(String? c) {
    _categorie = c;
    _incarcare();
  }

  @override
  Widget build(BuildContext context) {
    final lista = _lista;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Exerciții',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(_incarca ? 'Se încarcă...' : 'Exerciții găsite: $_total'),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('Toate'),
                    selected: _categorie == null,
                    onSelected: (_) => _alege(null),
                  ),
                ),
                for (final c in categoriiExercitii)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: _categorie == c,
                      onSelected: (_) => _alege(c),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _incarca
                ? const StareIncarcare()
                : _eroare != null
                    ? StareEroare(mesaj: _eroare!, onRetry: _incarcare)
                    : lista.isEmpty
                ? const Center(child: Text('Niciun exercițiu în această categorie.'))
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final latLarg = constraints.maxWidth >= 600;
                      Widget card(Exercitiu e) => _ExercitiuCard(
                            exercitiu: e,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => ExercitiuDetailScreen(exercitiu: e)),
                            ),
                          );
                      if (latLarg) {
                        return GridView.builder(
                          padding: const EdgeInsets.only(bottom: 16),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisExtent: 145,
                          ),
                          itemCount: lista.length,
                          itemBuilder: (_, i) => card(lista[i]),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: lista.length,
                        itemBuilder: (_, i) => card(lista[i]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ExercitiuCard extends StatelessWidget {
  final Exercitiu exercitiu;
  final VoidCallback onTap;

  const _ExercitiuCard({required this.exercitiu, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFF7F77DD),
                child: Icon(Icons.self_improvement, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exercitiu.titlu,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text('${exercitiu.categorie ?? 'Fără categorie'} · '
                        '${exercitiu.durataMinute} min'),
                    const SizedBox(height: 4),
                    Text(exercitiu.descriere,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
