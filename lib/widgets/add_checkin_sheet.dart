import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api.dart';
import '../services/api_client.dart';
import '../services/api_config.dart';
import '../services/mood_utils.dart';
import 'feedback.dart';

/// Fereastră modală (bottom sheet) cu formularul de check-in nou.
/// Validare: starea (1-5) este obligatorie; nota e opțională,
/// dar dacă e completată are între 5 și 200 de caractere.
/// La salvare trimite POST /inregistrari; dacă serverul răspunde 201,
/// returnează înregistrarea creată prin Navigator.pop.
class AddCheckinSheet extends StatefulWidget {
  const AddCheckinSheet({super.key});

  @override
  State<AddCheckinSheet> createState() => _AddCheckinSheetState();
}

class _AddCheckinSheetState extends State<AddCheckinSheet> {
  final _formKey = GlobalKey<FormState>();
  final _notaController = TextEditingController();
  int? _scor;

  @override
  void dispose() {
    _notaController.dispose();
    super.dispose();
  }

  bool _seSalveaza = false;

  Future<void> _salveaza() async {
    if (!_formKey.currentState!.validate()) return;
    final nota = _notaController.text.trim();
    setState(() => _seSalveaza = true);
    try {
      final creat = await Api.creeazaInregistrare(
        InregistrareStare(
          id: 0, // îl atribuie baza de date
          idUtilizator: utilizatorCurentId,
          data: dataAzi(),
          scorStare: _scor!,
          notaText: nota.isEmpty ? null : nota,
        ),
      );
      if (mounted) Navigator.pop(context, creat);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _seSalveaza = false);
      arataEroare(context, e.mesaj);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Check-in nou',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text('Cum te simți astăzi?'),
              const SizedBox(height: 12),
              FormField<int>(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (_) =>
                    _scor == null ? 'Alege o stare de la 1 la 5.' : null,
                builder: (state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      children: [
                        for (var i = 1; i <= 5; i++)
                          ChoiceChip(
                            label: Text('${emojiStare(i)} $i',
                                style: const TextStyle(fontSize: 18)),
                            selected: _scor == i,
                            onSelected: (_) {
                              setState(() => _scor = i);
                              state.didChange(i);
                            },
                          ),
                      ],
                    ),
                    if (state.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          state.errorText!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notaController,
                maxLines: 3,
                maxLength: 200,
                decoration: const InputDecoration(
                  labelText: 'Notă (opțional)',
                  border: OutlineInputBorder(),
                ),
                validator: (valoare) {
                  final text = (valoare ?? '').trim();
                  if (text.isNotEmpty && text.length < 5) {
                    return 'Nota trebuie să aibă cel puțin 5 caractere.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Anulează'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _seSalveaza ? null : _salveaza,
                    child: Text(_seSalveaza ? 'Se salvează...' : 'Salvează'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
