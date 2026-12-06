import 'package:material_ui/material_ui.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import 'exercitii_screen.dart';
import 'home_screen.dart';
import 'jurnal_screen.dart';
import 'profil_screen.dart';

/// Cadrul principal al aplicației după autentificare:
/// Header comun sus, 4 secțiuni (bară de navigare jos) și Footer comun.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _mergiLa(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pagini = <Widget>[
      HomeScreen(onNavigate: _mergiLa),
      const JurnalScreen(),
      const ExercitiiScreen(),
      const ProfilScreen(),
    ];

    return Scaffold(
      appBar: const AppHeader(),
      body: pagini[_index],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: _mergiLa,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Acasă'),
              NavigationDestination(icon: Icon(Icons.edit_note_outlined), selectedIcon: Icon(Icons.edit_note), label: 'Jurnal'),
              NavigationDestination(icon: Icon(Icons.self_improvement_outlined), selectedIcon: Icon(Icons.self_improvement), label: 'Exerciții'),
              NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
            ],
          ),
          const AppFooter(),
        ],
      ),
    );
  }
}
