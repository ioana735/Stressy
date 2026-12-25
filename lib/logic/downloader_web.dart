import 'dart:convert';
import 'dart:html' as html;
import 'dart:ui' show Rect;

import 'export_result.dart';

/// Descarca un fisier pe web (declanseaza download-ul din browser).
/// Pe iOS Safari, un fisier .ics deschide „Add to Calendar".
Future<ExportResult> downloadText(String filename, String content, String mime,
    {Rect? origin}) async {
  final bytes = utf8.encode(content);
  final blob = html.Blob([bytes], mime);
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)
    ..download = filename
    ..style.display = 'none';
  html.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
  html.Url.revokeObjectUrl(url);
  return ExportResult.downloaded;
}
