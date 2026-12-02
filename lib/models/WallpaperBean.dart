import 'package:wallpaper/models/LayerBean.dart';

import '../utils/const.dart';

class WallpaperBean {
  /*bing wallpaper field*/
  String? startdate;
  String? fullstartdate;
  String? enddate;
  String? url;
  String? urlbase;
  String? copyright;
  String? copyrightlink;
  String? title;
  String? quiz;
  bool? wp;
  String? hsh;
  int? drk;
  int? top;
  int? bot;
  List? hs;

  /*local json wallpaper field*/
  String? thumbnail;
  String? preview;
  LayerBean? pictures;

  get imageUrl => thumbnail ?? '${BaseUrl.image_base_url}$urlbase${BaseUrl.image_suffix}';

  WallpaperBean(
      {required this.startdate,
      required this.fullstartdate,
      required this.enddate,
      required this.url,
      required this.urlbase,
      required this.copyright,
      required this.copyrightlink,
      required this.title,
      required this.quiz,
      required this.wp,
      required this.hsh,
      required this.drk,
      required this.top,
      required this.bot,
      required this.hs,
      required this.thumbnail,
      required this.preview,
      required this.pictures});

  factory WallpaperBean.empty() {
    return WallpaperBean(
        startdate: null,
        fullstartdate: null,
        enddate: null,
        url: null,
        urlbase: null,
        copyright: null,
        copyrightlink: null,
        title: null,
        quiz: null,
        wp: null,
        hsh: null,
        drk: null,
        top: null,
        bot: null,
        hs: null,
        thumbnail: null,
        preview: null,
        pictures: null);
  }

  factory WallpaperBean.fromJson(Map<String, dynamic> json) {
    return WallpaperBean(
        startdate: json['startdate'],
        fullstartdate: json['fullstartdate'],
        enddate: json['enddate'],
        url: json['url'],
        urlbase: json['urlbase'],
        copyright: json['copyright'],
        copyrightlink: json['copyrightlink'],
        title: json['title'],
        quiz: json['quiz'],
        wp: json['wp'],
        hsh: json['hsh'],
        drk: json['drk'],
        top: json['top'],
        bot: json['bot'],
        hs: json['hs'],
        thumbnail: json['thumbnail'],
        preview: json['preview'],
        pictures: LayerBean.fromJson(json));
  }
}
