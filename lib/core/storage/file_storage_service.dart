import 'dart:io';
import 'package:archive/archive_io.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/clients/domain/enums/document_category.dart';

abstract class FileStorageService {
  Future<String> getCategoryFolder(int clientId, DocumentCategory category);
  Future<String> copyFile({
    required int clientId,
    required DocumentCategory category,
    required String sourceFilePath,
    required String displayName,
  });
  Future<String> renameFile(String currentFilePath, String newDisplayName);
  Future<void> deleteFile(String filePath);
  Future<void> deleteClientFolder(int clientId);
  Future<int> getFileSize(String filePath);
  Future<void> exportBackup(String destinationPath, File databaseFile);
  Future<void> importBackup(String sourcePath, String dbDestinationPath);
}

class FileStorageServiceImpl implements FileStorageService {
  Future<String> get _basePath async {
    final docs = await getApplicationDocumentsDirectory();
    return p.join(docs.path, 'accountpro', 'clients');
  }

  @override
  Future<String> getCategoryFolder(
    int clientId,
    DocumentCategory category,
  ) async {
    final base = await _basePath;
    final folder = Directory(
      p.join(base, clientId.toString(), category.dbValue),
    );
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    return folder.path;
  }

  @override
  Future<String> copyFile({
    required int clientId,
    required DocumentCategory category,
    required String sourceFilePath,
    required String displayName,
  }) async {
    final folder = await getCategoryFolder(clientId, category);
    final sourceFile = File(sourceFilePath);

    String targetPath = p.join(folder, '$displayName.pdf');
    int counter = 2;
    while (await File(targetPath).exists()) {
      targetPath = p.join(folder, '${displayName}_$counter.pdf');
      counter++;
    }

    await sourceFile.copy(targetPath);
    return targetPath;
  }

  @override
  Future<String> renameFile(
    String currentFilePath,
    String newDisplayName,
  ) async {
    final file = File(currentFilePath);
    if (!await file.exists()) throw Exception('File not found');

    final folder = p.dirname(currentFilePath);
    String targetPath = p.join(folder, '$newDisplayName.pdf');

    int counter = 2;
    while (await File(targetPath).exists()) {
      targetPath = p.join(folder, '${newDisplayName}_$counter.pdf');
      counter++;
    }

    await file.rename(targetPath);
    return targetPath;
  }

  @override
  Future<void> deleteFile(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  @override
  Future<void> deleteClientFolder(int clientId) async {
    final base = await _basePath;
    final folder = Directory(p.join(base, clientId.toString()));
    if (await folder.exists()) {
      await folder.delete(recursive: true);
    }
  }

  @override
  Future<int> getFileSize(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      return await file.length();
    }
    return 0;
  }

  @override
  Future<void> exportBackup(String destinationPath, File databaseFile) async {
    final encoder = ZipFileEncoder();
    encoder.create(destinationPath);

    // Add database
    await encoder.addFile(databaseFile, 'accountpro.db');

    // Add documents
    final base = await _basePath;
    final clientsDir = Directory(base);
    if (await clientsDir.exists()) {
      await encoder.addDirectory(clientsDir);
    }

    encoder.close();
  }

  @override
  Future<void> importBackup(String sourcePath, String dbDestinationPath) async {
    final bytes = await File(sourcePath).readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes);

    for (final file in archive) {
      final filename = file.name;
      if (file.isFile) {
        final data = file.content as List<int>;
        if (filename == 'accountpro.db') {
          await File(dbDestinationPath).writeAsBytes(data);
        } else {
          final base = await getApplicationDocumentsDirectory();
          final path = p.join(base.path, 'accountpro', 'clients', filename);
          await File(path).create(recursive: true);
          await File(path).writeAsBytes(data);
        }
      }
    }
  }
}

final fileStorageServiceProvider = Provider<FileStorageService>((ref) {
  return FileStorageServiceImpl();
});
