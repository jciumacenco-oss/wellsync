import 'package:material_ui/material_ui.dart';
import '../../services/theme_controller.dart';
import 'admin_dashboard_screen.dart';
import 'admin_exercitii_screen.dart';
import 'admin_utilizatori_screen.dart';

/// Panoul de administrare cu Sidebar:
/// pe ecran lat (>= 800) bara laterală este permanentă, altfel este un Drawer.
class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 0;

  static const _titluri = ['Panou de control', 'Exerciții', 'Utilizatori'];

  void _selecteaza(int i, {required bool drawer}) {
    if (drawer) Navigator.pop(context); // închide Drawer-ul
    setState(() => _index = i);
  }

  void _iesire() {
    // Revine la aplicația principală, indiferent dacă Drawer-ul e deschis.
    Navigator.popUntil(context, (r) => r.isFirst || r.settings.name == '/app');
  }

  Widget _sidebar({required bool drawer}) {
    Widget item(int i, IconData icon, String text) => ListTile(
          leading: Icon(icon),
          title: Text(text),
          selected: _index == i,
          onTap: () => _selecteaza(i, drawer: drawer),
        );

    return Container(
      width: 250,
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Text('WellSync Admin',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Expanded(
              child: ListView(
                children: [
                  item(0, Icons.dashboard_outlined, 'Panou'),
                  item(1, Icons.self_improvement, 'Exerciții'),
                  item(2, Icons.people_outline, 'Utilizatori'),
                ],
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.arrow_back),
              title: const Text('Înapoi în aplicație'),
              onTap: _iesire,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lat = MediaQuery.of(context).size.width >= 800;
    final esteDark = Theme.of(context).brightness == Brightness.dark;

    final continut = <Widget>[
      const AdminDashboardScreen(),
      const AdminExercitiiScreen(),
      const AdminUtilizatoriScreen(),
    ][_index];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF26215C),
        foregroundColor: Colors.white,
        title: Text(_titluri[_index]),
        actions: [
          IconButton(
            tooltip: esteDark ? 'Mod luminos' : 'Mod întunecat',
            icon: Icon(esteDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: comutaTema,
          ),
        ],
      ),
      drawer: lat ? null : Drawer(child: _sidebar(drawer: true)),
      body: lat
          ? Row(
              children: [
                _sidebar(drawer: false),
                const VerticalDivider(width: 1),
                Expanded(child: continut),
              ],
            )
          : continut,
    );
  }
}
