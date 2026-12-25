import 'dart:convert';
import 'dart:ui' show Rect;

import 'package:share_plus/share_plus.dart';

import 'export_result.dart';

/// Android / iOS: deschide fereastra de share a sistemului cu fisierul.
Future<ExportResult> downloadText(String filename, String content, String mime,
    {Rect? origin}) async {
  try {
    await SharePlus.instance.share(ShareParams(
      files: [XFile.fromData(utf8.encode(content), mimeType: mime)],
      fileNameOverrides: [filename],
      sharePositionOrigin: origin,
    ));
    return ExportResult.shared;
  } catch (_) {
    return ExportResult.failed;
  }
}
