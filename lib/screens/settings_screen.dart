import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return ListView(
      children: [
        SwitchListTile(
          title: const Text('Dark Mode'),
          value: theme.isDark,
          onChanged: (_) => theme.toggleTheme(),
        ),
      ],
    );
  }
}
