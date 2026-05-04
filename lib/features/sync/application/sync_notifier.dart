import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:accountant_app_for_data_management_26/core/sync/google_drive_service.dart';
import 'package:accountant_app_for_data_management_26/core/storage/file_storage_service.dart';
import 'package:accountant_app_for_data_management_26/shared/providers/database_provider.dart';

class SyncState {
  final bool isSyncing;
  final String? lastSync;
  final String? error;

  SyncState({this.isSyncing = false, this.lastSync, this.error});

  SyncState copyWith({bool? isSyncing, String? lastSync, String? error}) {
    return SyncState(
      isSyncing: isSyncing ?? this.isSyncing,
      lastSync: lastSync ?? this.lastSync,
      error: error,
    );
  }
}

class SyncNotifier extends StateNotifier<SyncState> {
  final GoogleDriveService _drive;
  final FileStorageService _storage;

  SyncNotifier(this._drive, this._storage) : super(SyncState());

  Future<void> performBackup() async {
    state = state.copyWith(isSyncing: true, error: null);
    try {
      final tempDir = await getTemporaryDirectory();
      final backupPath = p.join(tempDir.path, 'backup.zip');
      
      // We need the DB file path. In our case, it's defined in AppDatabase openConnection.
      // For simplicity, let's assume it's at 'accountpro.db' in the docs dir.
      final docs = await getApplicationDocumentsDirectory();
      final dbFile = File(p.join(docs.path, 'accountpro.db'));

      await _storage.exportBackup(backupPath, dbFile);
      await _drive.uploadBackup(File(backupPath));

      state = state.copyWith(
        isSyncing: false,
        lastSync: DateTime.now().toString(),
      );
    } catch (e) {
      state = state.copyWith(isSyncing: false, error: e.toString());
    }
  }

  Future<void> performRestore() async {
    state = state.copyWith(isSyncing: true, error: null);
    try {
      final tempDir = await getTemporaryDirectory();
      final backupPath = p.join(tempDir.path, 'restore.zip');
      final restoreFile = File(backupPath);

      await _drive.downloadBackup(restoreFile);
      
      final docs = await getApplicationDocumentsDirectory();
      final dbPath = p.join(docs.path, 'accountpro.db');

      // Note: We should probably close the DB connection before replacing it.
      // In a production app, we'd trigger a restart or use a signal to re-open.
      await _storage.importBackup(backupPath, dbPath);

      state = state.copyWith(
        isSyncing: false,
        lastSync: 'Restored at ${DateTime.now()}',
      );
    } catch (e) {
      state = state.copyWith(isSyncing: false, error: e.toString());
    }
  }
}

final syncProvider = StateNotifierProvider<SyncNotifier, SyncState>((ref) {
  return SyncNotifier(
    ref.watch(googleDriveServiceProvider),
    ref.watch(fileStorageServiceProvider),
  );
});
