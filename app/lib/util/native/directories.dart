import 'dart:io' show Directory, Platform;

import 'package:flutter/foundation.dart';
import 'package:lansend_app/config/brand.dart';
import 'package:path_provider/path_provider.dart' as path;

Future<String> getDefaultDestinationDirectory() async {
  final String baseDirectory;
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      final dir = await path.getDownloadsDirectory();
      baseDirectory = dir?.path ?? '/storage/emulated/0/Download';
      break;
    case TargetPlatform.iOS:
      baseDirectory = (await path.getApplicationDocumentsDirectory()).path;
      break;
    case TargetPlatform.linux:
    case TargetPlatform.macOS:
    case TargetPlatform.windows:
    case TargetPlatform.fuchsia:
      var downloadDir = await path.getDownloadsDirectory();
      if (downloadDir == null) {
        if (defaultTargetPlatform == TargetPlatform.windows) {
          downloadDir = Directory('${Platform.environment['HOMEPATH']}/Downloads');
          if (!downloadDir.existsSync()) {
            downloadDir = Directory(Platform.environment['HOMEPATH']!);
          }
        } else {
          downloadDir = Directory('${Platform.environment['HOME']}/Downloads');
          if (!downloadDir.existsSync()) {
            downloadDir = Directory(Platform.environment['HOME']!);
          }
        }
      }
      baseDirectory = downloadDir.path;
      break;
  }

  final normalizedBase = baseDirectory.replaceAll('\\', '/');
  final destination = '$normalizedBase/${LANSendBrand.defaultDownloadFolder}';
  try {
    await Directory(destination).create(recursive: true);
    return destination;
  } catch (_) {
    // Preserve receiving capability on restricted/scoped-storage platforms.
    return normalizedBase;
  }
}

Future<String> getCacheDirectory() async {
  return (await path.getTemporaryDirectory()).path;
}
