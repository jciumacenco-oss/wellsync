import 'package:material_ui/material_ui.dart';
import 'screens/about_screen.dart';
import 'screens/acces_interzis_screen.dart';
import 'screens/admin/admin_shell.dart';
import 'screens/contact_screen.dart';
import 'screens/help_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding_screen.dart';
import 'screens/register_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'services/api_client.dart';
import 'services/session.dart';
import 'services/theme_controller.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  // Dacă serverul răspunde 401 (token expirat), ștergem sesiunea și mergem la login.
  ApiClient.laSesiuneExpirata = () async {
    await Session.iesire();
    navigatorKey.currentState?.pushNamedAndRemoveUntil('/login', (r) => false);
  };
  runApp(const WellSyncApp());
}

class WellSyncApp extends StatelessWidget {
  const WellSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF6B4EFF);
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mod, _) {
        return MaterialApp(
          title: 'WellSync',
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          themeMode: mod,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: seed),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: seed,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          initialRoute: '/',
          routes: {
            '/': (_) => const SplashScreen(),
            '/onboarding': (_) => const OnboardingScreen(),
            '/login': (_) => const LoginScreen(),
            '/register': (_) => const RegisterScreen(),
            '/app': (_) => const MainShell(),
            '/help': (_) => const HelpScreen(),
            '/about': (_) => const AboutScreen(),
            '/contact': (_) => const ContactScreen(),
            '/settings': (_) => const SettingsScreen(),
            '/admin': (_) => Session.esteAdmin ? const AdminShell() : const AccesInterzisScreen(),
          },
        );
      },
    );
  }
}
