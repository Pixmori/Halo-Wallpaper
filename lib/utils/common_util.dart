import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../colors.dart';
import '../models/WallpaperBean.dart';
import 'aes.dart';

class CommonUtil {
  static Future<List<WallpaperBean>> getJsonData(String jsonFile) async {
    final jsonString = await rootBundle.loadString('assets/data/$jsonFile');
    final jsonData = jsonDecode(jsonString);
    return List<WallpaperBean>.from(jsonData.map((e) => WallpaperBean.fromJson(e)));
  }

  static Future<List<WallpaperBean>> getEncryptJsonData(String jsonFile) async {
    final encryptData = await rootBundle.loadString('assets/data/$jsonFile');
    final String jsonString =
        AES.decryptAes(encryptedStr: encryptData, keyStr: '697820e95bc48213089043cdca47e35f', ivStr: '1a2b3d4e5f6g7h8i');
    final jsonData = jsonDecode(jsonString);
    return List<WallpaperBean>.from(jsonData.map((e) => WallpaperBean.fromJson(e)));
  }

  static List<WallpaperBean> emptyList() {
    List<WallpaperBean> list = [];
    for (int i = 0; i < 30; i++) {
      list.add(WallpaperBean.empty());
    }
    return list;
  }

  static showToast(String msg) {
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.background,
        textColor: Colors.white,
        fontSize: 16.0);
  }
}
