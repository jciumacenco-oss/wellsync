import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';
import 'services/theme_controller.dart';

void main() {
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
          home: const HomeScreen(),
        );
      },
    );
  }
}
