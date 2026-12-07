import 'package:material_ui/material_ui.dart';
import '../services/api.dart';
import '../services/api_client.dart';
import '../services/api_config.dart';
import '../widgets/stari_incarcare.dart';
import '../services/theme_controller.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/feedback.dart';

/// Setări: notificări, ore implicite de culcare/trezire, temă.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificari = false;
  TimeOfDay _culcare = const TimeOfDay(hour: 23, minute: 0);
  TimeOfDay _trezire = const TimeOfDay(hour: 7, minute: 0);
  bool _incarca = true;
  bool _seSalveaza = false;
  String? _eroare;

  static TimeOfDay _parse(String? text, TimeOfDay implicit) {
    if (text == null) return implicit;
    final p = text.split(':');
    if (p.length != 2) return implicit;
    final h = int.tryParse(p[0]);
    final m = int.tryParse(p[1]);
    if (h == null || m == null) return implicit;
    return TimeOfDay(hour: h, minute: m);
  }

  static String _format(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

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
      final u = await Api.utilizator(utilizatorCurentId);
      if (!mounted) return;
      setState(() {
        _notificari = u.notificariActivate ?? false;
        _culcare = _parse(u.oraCulcareImplicita, _culcare);
        _trezire = _parse(u.oraTrezireImplicita, _trezire);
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

  /// PATCH /utilizatori/:id - se trimit doar setările.
  Future<void> _salveaza() async {
    setState(() => _seSalveaza = true);
    try {
      await Api.modificaSetari(
        utilizatorCurentId,
        notificari: _notificari,
        oraCulcare: _format(_culcare),
        oraTrezire: _format(_trezire),
      );
      if (!mounted) return;
      arataSucces(context, 'Setările au fost salvate.');
    } on ApiException catch (e) {
      if (!mounted) return;
      arataEroare(context, e.mesaj);
    } finally {
      if (mounted) setState(() => _seSalveaza = false);
    }
  }

  Future<void> _alege(bool culcare) async {
    final ales = await showTimePicker(
      context: context,
      initialTime: culcare ? _culcare : _trezire,
    );
    if (ales != null) {
      setState(() {
        if (culcare) {
          _culcare = ales;
        } else {
          _trezire = ales;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = themeModeNotifier.value == ThemeMode.dark;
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
                const Text('Setări',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        secondary: const Icon(Icons.notifications_outlined),
                        title: const Text('Notificări'),
                        subtitle: const Text('Memento zilnic pentru check-in'),
                        value: _notificari,
                        onChanged: (v) => setState(() => _notificari = v),
                      ),
                      ListTile(
                        leading: const Icon(Icons.bedtime_outlined),
                        title: const Text('Ora de culcare'),
                        trailing: Text(_format(_culcare)),
                        onTap: () => _alege(true),
                      ),
                      ListTile(
                        leading: const Icon(Icons.wb_sunny_outlined),
                        title: const Text('Ora de trezire'),
                        trailing: Text(_format(_trezire)),
                        onTap: () => _alege(false),
                      ),
                      SwitchListTile(
                        secondary: const Icon(Icons.dark_mode_outlined),
                        title: const Text('Temă întunecată'),
                        value: dark,
                        onChanged: (_) {
                          comutaTema();
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _seSalveaza ? null : _salveaza,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(_seSalveaza ? 'Se salvează...' : 'Salvează'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
