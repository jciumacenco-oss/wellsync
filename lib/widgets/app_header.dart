import 'package:material_ui/material_ui.dart';

/// Header-ul comun, afișat pe toate paginile aplicației WellSync.
/// Echivalentul componentei Header.tsx din exemplul Next.js al laboratorului.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF26215C),
      foregroundColor: Colors.white,
      elevation: 0,
      title: const Text(
        'WellSync',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}