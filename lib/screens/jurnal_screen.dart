import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api.dart';
import '../services/api_client.dart';
import '../services/api_config.dart';
import '../widgets/stari_incarcare.dart';
import '../widgets/add_checkin_sheet.dart';
import '../widgets/feedback.dart';
import '../widgets/mood_card.dart';
import 'detail_screen.dart';

enum FiltruStare { toate, pozitive, negative }

/// Lista principală: jurnalul stărilor, citit din API (GET /inregistrari).
/// Filtrare cu chips, pagină de detaliu, adăugare printr-o fereastră modală.
class JurnalScreen extends StatefulWidget {
  const JurnalScreen({super.key});

  @override
  State<JurnalScreen> createState() => _JurnalScreenState();
}

class _JurnalScreenState extends State<JurnalScreen> {
  FiltruStare _filtru = FiltruStare.toate;
  List<InregistrareStare> _toate = [];
  bool _incarca = true;
  String? _eroare;

  @override
  void initState() {
    super.initState();
    _incarcare();
  }

  Future<void> _incarcare() async {
    setState(() {
      _incarca = true;
      _eroare = null;
    });
    try {
      final r = await Api.inregistrari(utilizatorCurentId);
      if (!mounted) return;
      setState(() {
        _toate = r.elemente;
        _incarca = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _eroare = e.mesaj;
        _incarca = false;
      });
    }
  }

  List<InregistrareStare> get _vizibile {
    switch (_filtru) {
      case FiltruStare.pozitive:
        return _toate.where((i) => i.scorStare >= 4).toList();
      case FiltruStare.negative:
        return _toate.where((i) => i.scorStare <= 2).toList();
      case FiltruStare.toate:
        return _toate;
    }
  }

  Future<void> _adauga() async {
    final nou = await showModalBottomSheet<InregistrareStare>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const AddCheckinSheet(),
    );
    if (nou != null && mounted) {
      arataSucces(context, 'Check-in-ul a fost salvat.');
      _incarcare(); // reîncarcă lista din server
    }
  }

  void _deschideDetaliu(InregistrareStare i) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(inregistrare: i)),
    );
  }

  Widget _chip(String text, FiltruStare valoare) {
    return ChoiceChip(
      label: Text(text),
      selected: _filtru == valoare,
      onSelected: (_) => setState(() => _filtru = valoare),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lista = _vizibile;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _adauga,
        icon: const Icon(Icons.add),
        label: const Text('Check-in nou'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Jurnalul tău',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(_incarca ? 'Se încarcă...' : 'Afișate: ${lista.length} din ${_toate.length}'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                _chip('Toate', FiltruStare.toate),
                _chip('Zile bune (4-5)', FiltruStare.pozitive),
                _chip('Zile grele (1-2)', FiltruStare.negative),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _incarca
                  ? const StareIncarcare()
                  : _eroare != null
                      ? StareEroare(mesaj: _eroare!, onRetry: _incarcare)
                      : lista.isEmpty
                  ? const Center(child: Text('Nicio înregistrare pentru acest filtru.'))
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        final latLarg = constraints.maxWidth >= 600;
                        Widget card(InregistrareStare i) =>
                            MoodCard(inregistrare: i, onTap: () => _deschideDetaliu(i));
                        if (latLarg) {
                          return GridView.builder(
                            padding: const EdgeInsets.only(bottom: 90),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisExtent: 140,
                            ),
                            itemCount: lista.length,
                            itemBuilder: (_, index) => card(lista[index]),
                          );
                        }
                        return ListView.builder(
                          padding: const EdgeInsets.only(bottom: 90),
                          itemCount: lista.length,
                          itemBuilder: (_, index) => card(lista[index]),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
