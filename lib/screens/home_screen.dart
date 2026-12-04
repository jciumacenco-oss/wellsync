import 'package:material_ui/material_ui.dart';
import '../widgets/app_scaffold.dart';

/// Pagina principală (Acasă / Dashboard), deocamdată fără date reale —
/// echivalentul app/page.tsx din exemplul laboratorului.
/// Datele reale (wellbeing score, obiceiuri, insight) se vor conecta
/// în laboratoarele următoare.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Datele tale vor apărea aici.',
          style: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }
}
