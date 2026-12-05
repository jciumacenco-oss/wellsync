import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/mood_utils.dart';
import '../widgets/app_scaffold.dart';

/// Pagina de detaliu a unei înregistrări de stare (se deschide din listă).
class DetailScreen extends StatelessWidget {
  final InregistrareStare inregistrare;

  const DetailScreen({super.key, required this.inregistrare});

  @override
  Widget build(BuildContext context) {
    final culoare = culoareStare(inregistrare.scorStare);
    final nota = inregistrare.notaText;
    final sentiment = inregistrare.scorSentiment;

    return AppScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(emojiStare(inregistrare.scorStare),
                  style: const TextStyle(fontSize: 72)),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Stare: ${inregistrare.scorStare}/5 · '
                '${etichetaStare(inregistrare.scorStare)}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: culoare,
                ),
              ),
            ),
            const SizedBox(height: 24),
            _Rand(eticheta: 'Data', valoare: inregistrare.data),
            _Rand(eticheta: 'Notă', valoare: nota ?? 'Fără notă.'),
            _Rand(
              eticheta: 'Analiză de sentiment (NLP)',
              valoare: sentiment == null
                  ? etichetaSentiment(null)
                  : '${etichetaSentiment(sentiment)} '
                      '(${sentiment.toStringAsFixed(2)})',
            ),
            const SizedBox(height: 16),
            Center(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Înapoi la listă'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Rand extends StatelessWidget {
  final String eticheta;
  final String valoare;

  const _Rand({required this.eticheta, required this.valoare});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eticheta,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(valoare, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
