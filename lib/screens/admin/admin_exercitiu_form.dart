import 'package:material_ui/material_ui.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../services/validators.dart';

/// Formular Adăugare / Editare exercițiu (dialog) cu validare client-side.
/// Dacă [exercitiu] este null, se adaugă un exercițiu nou cu id-ul [idNou].
/// La salvare returnează Exercitiul prin Navigator.pop.
class AdminExercitiuForm extends StatefulWidget {
  final Exercitiu? exercitiu;
  final int idNou;

  const AdminExercitiuForm({super.key, this.exercitiu, this.idNou = 0});

  @override
  State<AdminExercitiuForm> createState() => _AdminExercitiuFormState();
}

class _AdminExercitiuFormState extends State<AdminExercitiuForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titlu;
  late final TextEditingController _descriere;
  late final TextEditingController _durata;
  String? _categorie;

  @override
  void initState() {
    super.initState();
    final e = widget.exercitiu;
    _titlu = TextEditingController(text: e?.titlu ?? '');
    _descriere = TextEditingController(text: e?.descriere ?? '');
    _durata = TextEditingController(text: e == null ? '' : '${e.durataMinute}');
    _categorie = e?.categorie;
  }

  @override
  void dispose() {
    _titlu.dispose();
    _descriere.dispose();
    _durata.dispose();
    super.dispose();
  }

  void _salveaza() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Exercitiu(
        id: widget.exercitiu?.id ?? widget.idNou,
        titlu: _titlu.text.trim(),
        descriere: _descriere.text.trim(),
        durataMinute: int.parse(_durata.text.trim()),
        categorie: _categorie,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editare = widget.exercitiu != null;
    return AlertDialog(
      title: Text(editare ? 'Editează exercițiul' : 'Adaugă exercițiu'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _titlu,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                      labelText: 'Titlu', border: OutlineInputBorder()),
                  validator: (v) => valideazaLungimeMinima(v, 3, 'Titlul'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descriere,
                  maxLines: 3,
                  decoration: const InputDecoration(
                      labelText: 'Descriere',
                      alignLabelWithHint: true,
                      border: OutlineInputBorder()),
                  validator: (v) => valideazaLungimeMinima(v, 10, 'Descrierea'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _durata,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: 'Durată (minute)', border: OutlineInputBorder()),
                  validator: (v) {
                    final t = (v ?? '').trim();
                    if (t.isEmpty) return 'Introdu durata.';
                    final n = int.tryParse(t);
                    if (n == null) return 'Durata trebuie să fie un număr întreg.';
                    if (n < 1 || n > 120) return 'Durata trebuie să fie între 1 și 120 de minute.';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _categorie,
                  decoration: const InputDecoration(
                      labelText: 'Categorie', border: OutlineInputBorder()),
                  items: [
                    for (final c in categoriiExercitii)
                      DropdownMenuItem(value: c, child: Text(c)),
                  ],
                  onChanged: (v) => setState(() => _categorie = v),
                  validator: (v) => v == null ? 'Alege o categorie.' : null,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Anulează'),
        ),
        FilledButton(
          onPressed: _salveaza,
          child: Text(editare ? 'Salvează' : 'Adaugă'),
        ),
      ],
    );
  }
}
