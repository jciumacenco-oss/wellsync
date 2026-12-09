import 'package:material_ui/material_ui.dart';
import '../widgets/app_scaffold.dart';

/// Afișat când un utilizator fără rol de administrator ajunge la /admin.
/// Protecția reală este pe server (403); acest ecran doar evită o interfață inutilă.
class AccesInterzisScreen extends StatelessWidget {
  const AccesInterzisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline, size: 56),
              const SizedBox(height: 12),
              const Text('Acces interzis',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Această zonă este doar pentru administratori.',
                  textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Înapoi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
