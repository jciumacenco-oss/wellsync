import 'package:material_ui/material_ui.dart';

/// Prezentarea aplicației în 3 pași, cu indicator de pagină și buton de sărit peste.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _pagina = 0;

  static const _pagini = [
    (Icons.edit_note, 'Check-in zilnic rapid',
        'Notează-ți starea în câteva secunde, cu o notă opțională despre ziua ta.'),
    (Icons.nightlight_round, 'Obiceiurile contează',
        'Somn, activitate, timp pe telefon și hidratare, pe care le vezi lângă starea ta.'),
    (Icons.insights, 'Corelații, nu diagnostic',
        'WellSync te ajută să observi legături între obiceiuri și stare. Nu este un instrument medical.'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _inainte() {
    if (_pagina == _pagini.length - 1) {
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                child: const Text('Sari peste'),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pagini.length,
                onPageChanged: (i) => setState(() => _pagina = i),
                itemBuilder: (_, i) {
                  final p = _pagini[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(p.$1, size: 96, color: scheme.primary),
                        const SizedBox(height: 24),
                        Text(
                          p.$2,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(p.$3, textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _pagini.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.all(4),
                    width: _pagina == i ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _pagina == i ? scheme.primary : scheme.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _inainte,
                  child: Text(_pagina == _pagini.length - 1 ? 'Începe' : 'Înainte'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
