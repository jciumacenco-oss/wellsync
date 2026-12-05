import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/mood_utils.dart';

/// Card reutilizabil care afișează o înregistrare de stare în listă.
class MoodCard extends StatelessWidget {
  final InregistrareStare inregistrare;
  final VoidCallback onTap;

  const MoodCard({super.key, required this.inregistrare, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final culoare = culoareStare(inregistrare.scorStare);
    final nota = inregistrare.notaText;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: culoare.withValues(alpha: 0.6), width: 1.5),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Text(emojiStare(inregistrare.scorStare),
                  style: const TextStyle(fontSize: 34)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      inregistrare.data,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text('Stare: ${inregistrare.scorStare}/5 · '
                        '${etichetaStare(inregistrare.scorStare)}'),
                    const SizedBox(height: 4),
                    Text(
                      nota ?? 'Fără notă.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontStyle: nota == null ? FontStyle.italic : FontStyle.normal,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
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
