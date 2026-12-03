import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';

typedef ProgressCallback = void Function(double progress);

class DownloadUtils {
  static Future<bool> downloadFile(String url, ProgressCallback? callback) async {
    try {
      final response = await HttpClient().getUrl(Uri.parse(url));
      final httpClientResponse = await response.close();
      final Directory tempDir = await getTemporaryDirectory();
      String appDocPath = tempDir.path;
      int totalBytes = httpClientResponse.contentLength;
      var content = httpClientResponse.headers.contentType!;
      String contentType = httpClientResponse.headers.contentType!.mimeType;
      String mediaType = contentType.substring(contentType.lastIndexOf("/") + 1);
      var fileName = "${DateTime.now().millisecondsSinceEpoch}.$mediaType";
      File file = File('$appDocPath/$fileName');
      var fileStream = file.openWrite();
      var receivedBytes = 0;
      await for (var data in httpClientResponse) {
        fileStream.add(data);
        receivedBytes += data.length;
        String progress = (receivedBytes / totalBytes).toStringAsFixed(2);
        if (callback != null) {
          callback(double.parse(progress));
        }
      }
      await fileStream.flush();
      await fileStream.close();
      await ImageGallerySaverPlus.saveFile(file.path);
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<Uint8List> fetchImageByteData(String imageUrl) async {
    final request = await HttpClient().getUrl(Uri.parse(imageUrl));
    final response = await request.close();
    if (response.statusCode == 200) {
      Uint8List bytes = await consolidateHttpClientResponseBytes(response);
      return bytes;
    } else {
      throw Exception('Failed to load the image');
    }
  }
}
