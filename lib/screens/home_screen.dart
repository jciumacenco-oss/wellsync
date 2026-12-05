import 'package:material_ui/material_ui.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../widgets/add_checkin_sheet.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/mood_card.dart';
import 'detail_screen.dart';

enum FiltruStare { toate, pozitive, negative }

/// Pagina principală: jurnalul stărilor, generat dinamic din datele mock.
/// Interactivitate: filtrare (chips), deschidere pagină de detaliu,
/// adăugare check-in nou printr-o fereastră modală cu validare.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<InregistrareStare> _inregistrari = List.of(mockInregistrari);
  FiltruStare _filtru = FiltruStare.toate;

  List<InregistrareStare> get _vizibile {
    switch (_filtru) {
      case FiltruStare.pozitive:
        return _inregistrari.where((i) => i.scorStare >= 4).toList();
      case FiltruStare.negative:
        return _inregistrari.where((i) => i.scorStare <= 2).toList();
      case FiltruStare.toate:
        return _inregistrari;
    }
  }

  Future<void> _adauga() async {
    final nou = await showModalBottomSheet<InregistrareStare>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddCheckinSheet(idNou: _inregistrari.length + 1),
    );
    if (nou != null) {
      setState(() => _inregistrari.insert(0, nou));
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

    return AppScaffold(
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
            const Text(
              'Jurnalul tău',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('Afișate: ${lista.length} din ${_inregistrari.length}'),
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
              child: lista.isEmpty
                  ? const Center(child: Text('Nicio înregistrare pentru acest filtru.'))
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        // Responsive: o coloană pe telefon, două pe ecran lat.
                        final latLarg = constraints.maxWidth >= 600;
                        Widget card(InregistrareStare i) => MoodCard(
                              inregistrare: i,
                              onTap: () => _deschideDetaliu(i),
                            );
                        if (latLarg) {
                          return GridView.builder(
                            padding: const EdgeInsets.only(bottom: 90),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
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
