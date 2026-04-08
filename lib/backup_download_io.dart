import 'dart:io';

Future<String?> runStudentBackupDownload(String url, String filename) async {
  final client = HttpClient();
  try {
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();

    if (response.statusCode != 200) {
      throw HttpException(
        'Download failed (HTTP ${response.statusCode})',
        uri: Uri.parse(url),
      );
    }

    final file = File(filename);
    await response.pipe(file.openWrite());
    return file.absolute.path;
  } finally {
    client.close(force: true);
  }
}

