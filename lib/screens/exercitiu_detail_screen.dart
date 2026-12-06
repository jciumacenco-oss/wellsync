import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/feedback.dart';

/// Pagina de detaliu a unui exercițiu. Butonul de start afișează o
/// fereastră de confirmare, apoi o alertă verde de succes.
class ExercitiuDetailScreen extends StatelessWidget {
  final Exercitiu exercitiu;

  const ExercitiuDetailScreen({super.key, required this.exercitiu});

  Future<void> _start(BuildContext context) async {
    final ok = await confirma(
      context,
      titlu: 'Începi exercițiul?',
      mesaj: '„${exercitiu.titlu}” durează aproximativ ${exercitiu.durataMinute} minute. '
          'Găsește un loc liniștit și oprește notificările.',
      actiune: 'Începe',
    );
    if (ok && context.mounted) {
      arataSucces(context, 'Exercițiul a fost marcat ca încheiat. Bravo!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF7F77DD),
                    child: Icon(Icons.self_improvement, size: 44, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                Text(exercitiu.titlu,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: Text(exercitiu.categorie ?? 'Fără categorie')),
                    Chip(
                      avatar: const Icon(Icons.timer_outlined, size: 18),
                      label: Text('${exercitiu.durataMinute} min'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Descriere',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(exercitiu.descriere, style: const TextStyle(fontSize: 16, height: 1.4)),
                const SizedBox(height: 24),
                Row(
                  children: [
                    FilledButton.icon(
                      onPressed: () => _start(context),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Începe exercițiul'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Înapoi'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
