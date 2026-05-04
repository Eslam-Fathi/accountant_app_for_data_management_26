import 'package:accountant_app_for_data_management_26/features/sync/presentation/screens/sync_settings_screen.dart';
import 'package:accountant_app_for_data_management_26/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:accountant_app_for_data_management_26/features/settings/application/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      body: settingsAsync.when(
        data: (settings) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildSection(context, l10n.language),
            ListTile(
              leading: const Icon(Icons.language_outlined),
              title: Text(l10n.language),
              subtitle: Text(
                settings.languageCode == 'ar' ? l10n.arabic : l10n.english,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showLanguagePicker(context, ref, settings),
            ),
            const SizedBox(height: 16),
            _buildSection(context, 'Security'),
            ListTile(
              leading: const Icon(Icons.lock_outline),
              title: const Text('PIN Lock'),
              subtitle: const Text('Secure app with a 4-digit PIN'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            const SizedBox(height: 16),
            _buildSection(context, 'Data Management'),
            ListTile(
              leading: const Icon(Icons.cloud_sync_outlined),
              title: const Text('Google Drive Sync'),
              subtitle: const Text('Backup and restore your data'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SyncSettingsScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _buildSection(context, 'Organization'),
            ListTile(
              leading: const Icon(Icons.business_outlined),
              title: const Text('Company Profile'),
              subtitle: const Text('Set name, tax ID, and address'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  void _showLanguagePicker(
    BuildContext context,
    WidgetRef ref,
    AppSettings settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(l10n.english),
            onTap: () {
              ref
                  .read(settingsProvider.notifier)
                  .updateSetting('language_code', 'en');
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: Text(l10n.arabic),
            onTap: () {
              ref
                  .read(settingsProvider.notifier)
                  .updateSetting('language_code', 'ar');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }
}
