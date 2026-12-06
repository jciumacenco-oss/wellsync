import 'package:material_ui/material_ui.dart';
import '../widgets/app_scaffold.dart';

/// Pagina „Despre”: scopul aplicației, funcționalități, limite.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget punct(IconData icon, String text) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: const Color(0xFF7F77DD)),
              const SizedBox(width: 12),
              Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
            ],
          ),
        );

    return AppScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Despre WellSync',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text(
                  'WellSync este o aplicație mobilă pentru monitorizarea stării emoționale '
                  'și a obiceiurilor zilnice (somn, activitate, timp pe telefon, hidratare, '
                  'interacțiune socială), cu scopul de a observa legăturile dintre ele.',
                  style: TextStyle(fontSize: 15, height: 1.4),
                ),
                const SizedBox(height: 16),
                const Text('Ce poți face',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                punct(Icons.edit_note, 'Notezi zilnic cum te simți, printr-un check-in rapid.'),
                punct(Icons.insights, 'Vezi obiceiurile zilei și un scor de wellbeing.'),
                punct(Icons.self_improvement, 'Încerci exerciții scurte de respirație și relaxare.'),
                punct(Icons.support_agent, 'Găsești resurse de ajutor.'),
                const SizedBox(height: 16),
                const Text('Ce nu este',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text(
                  'WellSync este un instrument de auto-monitorizare. Nu pune diagnostice '
                  'și nu înlocuiește consultul unui specialist.',
                  style: TextStyle(fontSize: 15, height: 1.4),
                ),
                const SizedBox(height: 16),
                const Text('Context',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text(
                  'Proiect de licență, UTM – Centrul Universitar „B.P. Hasdeu” Cahul. '
                  'Versiunea curentă folosește date mock; conectarea la backend urmează.',
                  style: TextStyle(fontSize: 15, height: 1.4),
                ),
                const SizedBox(height: 20),
                Center(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Înapoi'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
