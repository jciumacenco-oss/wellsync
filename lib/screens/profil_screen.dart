import 'package:material_ui/material_ui.dart';
import '../data/mock_data.dart';
import '../widgets/feedback.dart';
import '../widgets/mood_card.dart';
import 'detail_screen.dart';

/// Profilul clientului: date personale, ultimele check-in-uri și legături
/// către setări, ajutor, despre, contact, panoul de administrare și ieșire.
class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  Future<void> _iesire(BuildContext context) async {
    final ok = await confirma(
      context,
      titlu: 'Ieși din cont?',
      mesaj: 'Vei reveni la ecranul de autentificare.',
      actiune: 'Ieși',
    );
    if (ok && context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final u = mockUtilizator;
    final initiale = u.nume
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0])
        .join();
    final recente = mockInregistrari.take(3).toList();

    Widget tile(IconData icon, String text, VoidCallback onTap) => ListTile(
          leading: Icon(icon),
          title: Text(text),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: const Color(0xFF6B4EFF),
                    child: Text(initiale,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(u.nume,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        Text(u.email),
                        Text('Membru din ${u.dataInregistrare}',
                            style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.bedtime_outlined),
                      title: const Text('Ora de culcare implicită'),
                      trailing: Text(u.oraCulcareImplicita ?? '-'),
                    ),
                    ListTile(
                      leading: const Icon(Icons.wb_sunny_outlined),
                      title: const Text('Ora de trezire implicită'),
                      trailing: Text(u.oraTrezireImplicita ?? '-'),
                    ),
                    ListTile(
                      leading: const Icon(Icons.notifications_outlined),
                      title: const Text('Notificări'),
                      trailing: Text(u.notificariActivate == true ? 'Activate' : 'Dezactivate'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text('Ultimele check-in-uri',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              for (final i in recente)
                MoodCard(
                  inregistrare: i,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailScreen(inregistrare: i)),
                  ),
                ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    tile(Icons.settings_outlined, 'Setări', () => Navigator.pushNamed(context, '/settings')),
                    tile(Icons.support_agent, 'Ajutor și resurse', () => Navigator.pushNamed(context, '/help')),
                    tile(Icons.info_outline, 'Despre WellSync', () => Navigator.pushNamed(context, '/about')),
                    tile(Icons.mail_outline, 'Contact', () => Navigator.pushNamed(context, '/contact')),
                    tile(Icons.admin_panel_settings_outlined, 'Panou administrare (demo)',
                        () => Navigator.pushNamed(context, '/admin')),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _iesire(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('Ieșire din cont'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
