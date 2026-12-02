import '../plugin/method_plugin.dart';

class PubMethodUtils {
  static void share(String url) {
    MethodPlugin.share(url);
  }

  static void feedback() {
    MethodPlugin.feedback();
  }

  static Future<String> getVersionName() {
    return MethodPlugin.getVersionName();
  }

  static void setWallpaper(String url, Function(bool) onCallback) {
    MethodPlugin.setWallpaper(url).then((value) => {onCallback(value)});
  }
}
