import 'package:material_ui/material_ui.dart';
import '../services/theme_controller.dart';

/// Header-ul comun, afișat pe toate paginile aplicației WellSync.
/// Conține titlul și butonul de comutare Light / Dark.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final esteDark = Theme.of(context).brightness == Brightness.dark;
    return AppBar(
      backgroundColor: const Color(0xFF26215C),
      foregroundColor: Colors.white,
      elevation: 0,
      title: const Text(
        'WellSync',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          tooltip: esteDark ? 'Mod luminos' : 'Mod întunecat',
          icon: Icon(esteDark ? Icons.light_mode : Icons.dark_mode),
          onPressed: comutaTema,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
