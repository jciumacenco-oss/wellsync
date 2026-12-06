import 'package:material_ui/material_ui.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import 'exercitiu_detail_screen.dart';

/// A doua listă principală: exercițiile de relaxare, cu filtru pe categorii.
/// Lista se citește din mockExercitii, deci modificările făcute din panoul
/// de administrare apar aici.
class ExercitiiScreen extends StatefulWidget {
  const ExercitiiScreen({super.key});

  @override
  State<ExercitiiScreen> createState() => _ExercitiiScreenState();
}

class _ExercitiiScreenState extends State<ExercitiiScreen> {
  String? _categorie; // null = toate

  @override
  Widget build(BuildContext context) {
    final lista = _categorie == null
        ? mockExercitii
        : mockExercitii.where((e) => e.categorie == _categorie).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Exerciții',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('Afișate: ${lista.length} din ${mockExercitii.length}'),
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
                    onSelected: (_) => setState(() => _categorie = null),
                  ),
                ),
                for (final c in categoriiExercitii)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: _categorie == c,
                      onSelected: (_) => setState(() => _categorie = c),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: lista.isEmpty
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
                            mainAxisExtent: 120,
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
