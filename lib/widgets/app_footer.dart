import 'package:material_ui/material_ui.dart';

/// Footer-ul comun, afișat jos pe toate paginile aplicației.
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF26215C),
      child: const SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: Text(
            'WellSync © 2026 · instrument de auto-monitorizare, nu de diagnostic clinic',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ),
      ),
    );
  }
}
