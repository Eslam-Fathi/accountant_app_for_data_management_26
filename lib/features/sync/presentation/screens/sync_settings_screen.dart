import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:accountant_app_for_data_management_26/core/sync/google_drive_service.dart';
import 'package:accountant_app_for_data_management_26/features/sync/application/sync_notifier.dart';

class SyncSettingsScreen extends ConsumerWidget {
  const SyncSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final syncState = ref.watch(syncProvider);
    final driveService = ref.watch(googleDriveServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Cloud Synchronization')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildInfoCard(),
          const SizedBox(height: 24),
          if (syncState.error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(syncState.error!, style: const TextStyle(color: Colors.red)),
            ),
          ListTile(
            leading: const Icon(Icons.backup, color: Colors.blue),
            title: const Text('Backup to Google Drive'),
            subtitle: Text(syncState.lastSync != null ? 'Last sync: ${syncState.lastSync}' : 'Never synced'),
            trailing: syncState.isSyncing 
                ? const CircularProgressIndicator()
                : IconButton(
                    icon: const Icon(Icons.cloud_upload),
                    onPressed: () => ref.read(syncProvider.notifier).performBackup(),
                  ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.restore, color: Colors.orange),
            title: const Text('Restore from Google Drive'),
            subtitle: const Text('This will overwrite all local data!'),
            trailing: syncState.isSyncing 
                ? const CircularProgressIndicator()
                : IconButton(
                    icon: const Icon(Icons.cloud_download),
                    onPressed: () => _confirmRestore(context, ref),
                  ),
          ),
          const Divider(),
          const SizedBox(height: 32),
          Center(
            child: TextButton.icon(
              onPressed: () => driveService.signOut(),
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out from Google'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      color: Colors.blue.withOpacity(0.1),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.info_outline, color: Colors.blue),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                'Data is synced to your private Google Drive App Data folder. Other apps cannot see this data.',
                style: TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmRestore(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Restore Data?'),
        content: const Text('All your local changes will be replaced by the backup from Google Drive. This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ref.read(syncProvider.notifier).performRestore();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Confirm Restore'),
          ),
        ],
      ),
    );
  }
}
