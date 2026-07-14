import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/widgets/dashboard_card.dart';
import '../../core/widgets/section_header.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingsViewModelProvider);
    final viewModel = ref.read(settingsViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionHeader(title: 'Preferences'),
          const SizedBox(height: 12),
          DashboardCard(
            child: Column(
              children: [
                SwitchListTile(
                  value: state.themeMode == ThemeMode.dark,
                  onChanged: viewModel.toggleTheme,
                  title: const Text('Dark Mode'),
                ),
                SwitchListTile(
                  value: state.notificationsEnabled,
                  onChanged: viewModel.toggleNotifications,
                  title: const Text('Notifications'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Data'),
          const SizedBox(height: 12),
          DashboardCard(
            child: Column(
              children: const [
                ListTile(
                  title: Text('Backup'),
                  trailing: Icon(Icons.backup_outlined),
                ),
                Divider(),
                ListTile(
                  title: Text('Restore'),
                  trailing: Icon(Icons.restore_outlined),
                ),
                Divider(),
                ListTile(
                  title: Text('Export Data'),
                  trailing: Icon(Icons.file_upload_outlined),
                ),
                Divider(),
                ListTile(
                  title: Text('About'),
                  trailing: Icon(Icons.info_outline),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(state.statusMessage),
        ],
      ),
    );
  }
}
