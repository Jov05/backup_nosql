import 'dart:html' as html;

Future<String?> runStudentBackupDownload(String url, String filename) async {
  final anchor = html.AnchorElement(href: url)
    ..download = filename
    ..style.display = 'none';

  html.document.body?.children.add(anchor);
  anchor.click();
  anchor.remove();
  return null;
}

