import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:drift/drift.dart';
import '../domain/enums/document_category.dart';
import '../../../core/storage/file_storage_service.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/providers/database_provider.dart';

class DocumentUploadNotifier extends StateNotifier<AsyncValue<void>> {
  final FileStorageService _storage;
  final AppDatabase _db;

  DocumentUploadNotifier(this._storage, this._db)
    : super(const AsyncValue.data(null));

  Future<void> uploadDocument({
    required int clientId,
    required DocumentCategory category,
    required String displayName,
  }) async {
    state = const AsyncValue.loading();
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result == null || result.files.single.path == null) {
        state = const AsyncValue.data(null);
        return;
      }

      final sourcePath = result.files.single.path!;
      final originalName = result.files.single.name;

      // Copy to sandbox
      final savedPath = await _storage.copyFile(
        clientId: clientId,
        category: category,
        sourceFilePath: sourcePath,
        displayName: displayName,
      );

      final size = await _storage.getFileSize(savedPath);

      // Save to DB
      await _db.clientDocumentsDao.insertDocument(
        ClientDocumentsCompanion(
          clientId: Value(clientId),
          category: Value(category.dbValue),
          displayName: Value(displayName),
          originalFilename: Value(originalName),
          filePath: Value(savedPath),
          fileSizeBytes: Value(size),
        ),
      );

      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteDocument(ClientDocument doc) async {
    state = const AsyncValue.loading();
    try {
      await _storage.deleteFile(doc.filePath);
      await _db.clientDocumentsDao.deleteDocument(doc.id);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final documentUploadProvider =
    StateNotifierProvider<DocumentUploadNotifier, AsyncValue<void>>((ref) {
      return DocumentUploadNotifier(
        ref.watch(fileStorageServiceProvider),
        ref.watch(databaseProvider),
      );
    });

final clientDocumentsProvider =
    StreamProvider.family<List<ClientDocument>, int>((ref, clientId) {
      return ref
          .watch(databaseProvider)
          .clientDocumentsDao
          .watchDocumentsForClient(clientId);
    });
