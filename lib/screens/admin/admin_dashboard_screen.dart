import 'package:material_ui/material_ui.dart';
import '../../data/mock_data.dart';

/// Panoul de control: statistici calculate din listele mock.
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stat = <(IconData, String, int)>[
      (Icons.self_improvement, 'Exerciții', mockExercitii.length),
      (Icons.people_outline, 'Utilizatori', mockUtilizatori.length),
      (Icons.edit_note, 'Check-in-uri', mockInregistrari.length),
      (Icons.support_agent, 'Resurse ajutor', mockResurse.length),
    ];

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
                      '${mockExercitii.where((e) => e.categorie == cat).length}',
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
