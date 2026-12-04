import 'package:material_ui/material_ui.dart';
import 'app_header.dart';

/// Layout comun pentru toate ecranele — echivalentul app/layout.tsx din
/// exemplul Next.js. Flutter nu are un "layout root" automat ca Next.js,
/// așa că folosim acest widget ca înveliș comun: fiecare ecran nou
/// (Dashboard, Jurnal, Statistici etc.) îl va folosi în loc de Scaffold.
class AppScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;

  const AppScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: body,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
