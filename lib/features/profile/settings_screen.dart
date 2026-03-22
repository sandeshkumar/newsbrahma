import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings',
            style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          // Theme section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Appearance',
                style: Theme.of(context).textTheme.titleMedium),
          ),
          RadioGroup<ThemeMode>(
            groupValue: themeMode,
            onChanged: (v) {
              if (v != null) {
                ref.read(themeModeProvider.notifier).setThemeMode(v);
              }
            },
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: const Text('System'),
                  subtitle: const Text('Follow device settings'),
                  value: ThemeMode.system,
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('Light'),
                  value: ThemeMode.light,
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('Dark'),
                  subtitle: const Text('OLED-optimized dark theme'),
                  value: ThemeMode.dark,
                ),
              ],
            ),
          ),
          const Divider(height: 32),

          // Notifications section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Notifications',
                style: Theme.of(context).textTheme.titleMedium),
          ),
          SwitchListTile(
            title: const Text('Push Notifications'),
            subtitle: const Text('Breaking news and trending stories'),
            value: true,
            onChanged: (_) {},
          ),
          SwitchListTile(
            title: const Text('Daily Digest'),
            subtitle: const Text('Top stories at your preferred time'),
            value: false,
            onChanged: (_) {},
          ),
          const Divider(height: 32),

          // About section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('About',
                style: Theme.of(context).textTheme.titleMedium),
          ),
          ListTile(
            title: const Text('Version'),
            trailing: Text('1.0.0',
                style: Theme.of(context).textTheme.bodyMedium),
          ),
          ListTile(
            title: const Text('Terms of Service'),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: () {},
          ),
          ListTile(
            title: const Text('Privacy Policy'),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: () {},
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
