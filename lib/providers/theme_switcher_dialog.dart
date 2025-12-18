// lib/widgets/theme_switcher_dialog.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/theme_provider.dart'; // Your Riverpod ThemeProvider

class ThemeSwitcherDialog extends ConsumerWidget {
  const ThemeSwitcherDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider); // Watch current theme mode
    final themeNotifier = ref.read(themeProvider.notifier);

    return SimpleDialog(
      title: const Text('Theme Settings'),
      children: [
        RadioListTile<ThemeMode>(
          title: const Text('Light'),
          value: ThemeMode.light,
          groupValue: themeMode,
          onChanged: (value) {
            themeNotifier.setThemeMode(value!);
            Navigator.pop(context);
          },
        ),
        RadioListTile<ThemeMode>(
          title: const Text('Dark'),
          value: ThemeMode.dark,
          groupValue: themeMode,
          onChanged: (value) {
            themeNotifier.setThemeMode(value!);
            Navigator.pop(context);
          },
        ),
        RadioListTile<ThemeMode>(
          title: const Text('System Default'),
          value: ThemeMode.system,
          groupValue: themeMode,
          onChanged: (value) {
            themeNotifier.setThemeMode(value!);
            Navigator.pop(context);
          },
        ),
        const Divider(),
        ListTile(
          title: const Text('Reset to Default'),
          leading: const Icon(Icons.restart_alt),
          onTap: () {
            themeNotifier.resetToDefault();
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
