import 'backup_download_io.dart'
    if (dart.library.html) 'backup_download_web.dart' as impl;

/// Downloads the backup from [url] and suggests [filename].
///
/// - On web: triggers a browser download and returns `null`.
/// - On IO platforms: saves to a local file and returns the saved path.
Future<String?> runStudentBackupDownload(String url, String filename) {
  return impl.runStudentBackupDownload(url, filename);
}

