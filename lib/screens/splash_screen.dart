import 'package:material_ui/material_ui.dart';
import '../services/session.dart';

/// Ecran de pornire: logo + titlu. Dacă există o sesiune salvată și validă (token verificat
/// la server), intră direct în aplicație; altfel merge la Onboarding.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _porneste();
  }

  Future<void> _porneste() async {
    final rezultate = await Future.wait<bool>([
      Session.restaureaza(),
      Future.delayed(const Duration(milliseconds: 1800), () => true),
    ]);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, rezultate[0] ? '/app' : '/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF26215C),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.spa, size: 72, color: Colors.white),
            SizedBox(height: 16),
            Text(
              'WellSync',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Starea ta, obiceiurile tale',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
