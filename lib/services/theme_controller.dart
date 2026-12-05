import 'package:material_ui/material_ui.dart';

/// Starea temei (Light / Dark). Header-ul o schimbă, iar MaterialApp o ascultă.
final ValueNotifier<ThemeMode> themeModeNotifier =
    ValueNotifier<ThemeMode>(ThemeMode.light);

void comutaTema() {
  themeModeNotifier.value =
      themeModeNotifier.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
}
