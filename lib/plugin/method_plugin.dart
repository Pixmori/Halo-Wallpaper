import 'package:flutter/services.dart';
import 'package:wallpaper/utils/download_utils.dart';

class MethodPlugin {
  static const MethodChannel _channel =
      MethodChannel('com.mobile.flutter.wallpaper/plugin');

  static void share(url) {
    _channel.invokeMethod('share', {"url": url});
  }

  static void feedback() {
    _channel.invokeMethod('feedback');
  }

  static Future<bool> setWallpaper(url) async {
    var byteData = await DownloadUtils.fetchImageByteData(url);
    return await _channel.invokeMethod('setWallpaper', {"image": byteData});
  }

  static Future<String> getVersionName() async {
    var versionName = await _channel.invokeMethod('getVersionName');
    return versionName;
  }
}
