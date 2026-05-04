import 'dart:io';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GoogleDriveService {
  GoogleSignIn get _googleSignIn => GoogleSignIn.instance;
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (!_initialized) {
      await _googleSignIn.initialize();
      _initialized = true;
    }
  }

  Future<GoogleSignInAccount?> signIn() async {
    await _ensureInitialized();
    return await _googleSignIn.authenticate();
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }

  Future<drive.DriveApi?> _getDriveApi() async {
    await _ensureInitialized();
    
    // attemptLightweightAuthentication is the replacement for signInSilently
    final account = await _googleSignIn.attemptLightweightAuthentication();
    if (account == null) return null;
    
    final scopes = [drive.DriveApi.driveAppdataScope];
    
    // In v7+, we must explicitly authorize scopes to get the authorization object
    final authResult = await account.authorizationClient.authorizeScopes(scopes);
    
    // The authClient extension is now on the GoogleSignInClientAuthorization object
    final authClient = authResult.authClient(scopes: scopes);
    
    return drive.DriveApi(authClient);
  }

  Future<void> uploadBackup(File file) async {
    final api = await _getDriveApi();
    if (api == null) throw Exception('Not signed in');

    final driveFile = drive.File();
    driveFile.name = 'accountpro_backup.zip';
    driveFile.parents = ['appDataFolder'];

    // Check if file exists to update instead of create
    final list = await api.files.list(
      spaces: 'appDataFolder',
      q: "name = 'accountpro_backup.zip'",
    );

    final media = drive.Media(file.openRead(), file.lengthSync());

    if (list.files != null && list.files!.isNotEmpty) {
      await api.files.update(driveFile, list.files!.first.id!, uploadMedia: media);
    } else {
      await api.files.create(driveFile, uploadMedia: media);
    }
  }

  Future<void> downloadBackup(File targetFile) async {
    final api = await _getDriveApi();
    if (api == null) throw Exception('Not signed in');

    final list = await api.files.list(
      spaces: 'appDataFolder',
      q: "name = 'accountpro_backup.zip'",
    );

    if (list.files == null || list.files!.isEmpty) {
      throw Exception('No backup found on Google Drive');
    }

    final fileId = list.files!.first.id!;
    final response = await api.files.get(fileId, downloadOptions: drive.DownloadOptions.fullMedia) as drive.Media;
    
    final fileStream = targetFile.openWrite();
    await response.stream.pipe(fileStream);
    await fileStream.close();
  }
}

final googleDriveServiceProvider = Provider<GoogleDriveService>((ref) {
  return GoogleDriveService();
});
