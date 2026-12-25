/// Exporta un fisier text. Pe web il descarca, pe telefon deschide fereastra
/// de share (de unde poate fi deschis in Calendar).
export 'downloader_native.dart' if (dart.library.html) 'downloader_web.dart';
export 'export_result.dart';
