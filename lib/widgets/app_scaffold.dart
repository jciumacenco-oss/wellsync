import 'package:material_ui/material_ui.dart';
import 'app_footer.dart';
import 'app_header.dart';

/// Layout comun pentru toate ecranele: Header sus, Footer jos.
/// Fiecare ecran îl folosește în loc de Scaffold.
class AppScaffold extends StatelessWidget {
  final Widget body;
  final Widget? floatingActionButton;

  const AppScaffold({
    super.key,
    required this.body,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: const AppFooter(),
    );
  }
}
