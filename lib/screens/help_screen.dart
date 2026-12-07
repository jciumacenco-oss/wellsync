import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api.dart';
import '../services/api_client.dart';
import '../widgets/stari_incarcare.dart';
import '../widgets/app_scaffold.dart';

/// Ajutor și resurse + avertisment: WellSync nu este instrument de diagnostic.
class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  List<ResursaAjutor> _resurse = [];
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
      final r = await Api.resurse();
      if (!mounted) return;
      setState(() {
        _resurse = r;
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

  IconData _icon(String tip) {
    switch (tip) {
      case 'urgenta':
        return Icons.emergency;
      case 'telefon':
        return Icons.phone_in_talk;
      case 'consiliere':
        return Icons.psychology_alt_outlined;
      default:
        return Icons.menu_book_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (_incarca) return const AppScaffold(body: StareIncarcare());
    if (_eroare != null) {
      return AppScaffold(body: StareEroare(mesaj: _eroare!, onRetry: _incarcare));
    }
    return AppScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ajutor și resurse',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Card(
                  color: scheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      'WellSync nu pune diagnostice și nu înlocuiește un specialist. '
                      'Dacă te simți în pericol sau cineva este în pericol, sună la 112.',
                      style: TextStyle(color: scheme.onErrorContainer, fontSize: 15),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                for (final r in _resurse)
                  Card(
                    child: ListTile(
                      leading: Icon(_icon(r.tip)),
                      title: Text(r.titlu),
                      subtitle: Text(r.descriere ?? ''),
                      trailing: Text(r.contact ?? '',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                const SizedBox(height: 8),
                Text(
                  'Notă: datele de contact marcate „de completat” sunt exemple '
                  'și vor fi înlocuite cu servicii reale, verificate.',
                  style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
