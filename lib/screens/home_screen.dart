import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api.dart';
import '../services/api_client.dart';
import '../services/api_config.dart';
import '../widgets/stari_incarcare.dart';

/// Pagina Home (tabloul de bord): Hero cu apeluri la acțiune, scorul de
/// wellbeing, obiceiurile de azi, insight-ul zilei și legături rapide.
/// Datele vin din API: /utilizatori/:id, /obiceiuri, /sesiuni-somn, /insighturi.
class HomeScreen extends StatefulWidget {
  final ValueChanged<int> onNavigate;

  const HomeScreen({super.key, required this.onNavigate});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Utilizator? _utilizator;
  ObiceiZilnic? _obiceiuri;
  SesiuneSomn? _somn;
  InsightCorelatie? _insight;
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
      final rezultate = await Future.wait<Object?>([
        Api.utilizator(utilizatorCurentId),
        Api.obiceiuriRecente(utilizatorCurentId),
        Api.somnRecent(utilizatorCurentId),
        Api.insightRecent(utilizatorCurentId),
      ]);
      if (!mounted) return;
      setState(() {
        _utilizator = rezultate[0] as Utilizator;
        _obiceiuri = rezultate[1] as ObiceiZilnic?;
        _somn = rezultate[2] as SesiuneSomn?;
        _insight = rezultate[3] as InsightCorelatie?;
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

  @override
  Widget build(BuildContext context) {
    if (_incarca) return const StareIncarcare();
    if (_eroare != null) return StareEroare(mesaj: _eroare!, onRetry: _incarcare);

    final onNavigate = widget.onNavigate;
    final o = _obiceiuri;
    final scor = o?.wellbeingScore ?? 0;
    final prenume = _utilizator!.nume.split(' ').first;

    final carduri = <_Obicei>[
      _Obicei(Icons.directions_walk, 'Pași', '${o?.pasi ?? 0}'),
      _Obicei(Icons.timer_outlined, 'Activitate', '${o?.minuteActivitate ?? 0} min'),
      _Obicei(Icons.phone_android, 'Telefon', '${o?.timpTelefonOre ?? 0} h'),
      _Obicei(Icons.water_drop_outlined, 'Apă', '${o?.pahareApa ?? 0} pahare'),
      _Obicei(Icons.groups_outlined, 'Social', o?.interactiuneSociala ?? '-'),
      _Obicei(Icons.bedtime_outlined, 'Somn', '${_somn?.durataOre ?? 0} h'),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HERO
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF26215C), Color(0xFF6B4EFF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bună, $prenume!',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      'Observă-ți starea și obiceiurile zilnice, într-un singur loc.',
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF26215C),
                          ),
                          onPressed: () => onNavigate(1),
                          icon: const Icon(Icons.add),
                          label: const Text('Check-in nou'),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white70),
                          ),
                          onPressed: () => onNavigate(2),
                          icon: const Icon(Icons.self_improvement),
                          label: const Text('Exerciții'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // SCOR WELLBEING
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 96,
                        height: 96,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 96,
                              height: 96,
                              child: CircularProgressIndicator(
                                value: scor / 100,
                                strokeWidth: 9,
                                color: const Color(0xFF7FB77E),
                                backgroundColor:
                                    Theme.of(context).colorScheme.surfaceContainerHighest,
                              ),
                            ),
                            Text('$scor',
                                style: const TextStyle(
                                    fontSize: 28, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Scor wellbeing de azi',
                                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text('Calculat din somn, activitate, timp pe telefon și stare. '
                                'Valoare citită din baza de date.'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // OBICEIURI
              const Text('Obiceiurile de azi',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              LayoutBuilder(builder: (context, c) {
                final coloane = c.maxWidth >= 600 ? 3 : 2;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: carduri.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: coloane,
                    mainAxisExtent: 84,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemBuilder: (_, i) {
                    final o = carduri[i];
                    return Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            Icon(o.icon, color: const Color(0xFF7F77DD)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(o.eticheta,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Theme.of(context).colorScheme.onSurfaceVariant)),
                                  Text(o.valoare,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
              const SizedBox(height: 20),

              // INSIGHT
              Card(
                color: Theme.of(context).colorScheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.lightbulb_outline),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Insight',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(_insight?.textInsight ?? 'Încă nu există insight-uri.'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // LEGĂTURI
              Wrap(
                spacing: 8,
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.support_agent, size: 18),
                    label: const Text('Ajutor și resurse'),
                    onPressed: () => Navigator.pushNamed(context, '/help'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.info_outline, size: 18),
                    label: const Text('Despre WellSync'),
                    onPressed: () => Navigator.pushNamed(context, '/about'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.mail_outline, size: 18),
                    label: const Text('Contact'),
                    onPressed: () => Navigator.pushNamed(context, '/contact'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _Obicei {
  final IconData icon;
  final String eticheta;
  final String valoare;
  _Obicei(this.icon, this.eticheta, this.valoare);
}
