import 'package:material_ui/material_ui.dart';

/// Indicator de încărcare, centrat.
class StareIncarcare extends StatelessWidget {
  const StareIncarcare({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

/// Eroare cu buton „Reîncearcă”.
class StareEroare extends StatelessWidget {
  final String mesaj;
  final VoidCallback onRetry;

  const StareEroare({super.key, required this.mesaj, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 48),
            const SizedBox(height: 12),
            Text(mesaj, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Reîncearcă'),
            ),
          ],
        ),
      ),
    );
  }
}
