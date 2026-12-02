import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:wallpaper/repos/http/http_client.dart';
import 'package:wallpaper/utils/const.dart';

class HttpRequest {
  static final SafeHttpClient _httpClient = SafeHttpClient(http.Client());

  static Future<dynamic> request<T>(String url, T Function(dynamic) fromJson,
      {method = 'GET', Map<String, dynamic>? params, Function(Object)? exception}) async {
    var headers = {'Sign': ''};
    http.Response? response;

    String errorMessage = '';
    try {
      if (method == 'GET') {
        response = await _httpClient.get(Uri.https(BaseUrl.json_base_url, url, params), headers: headers);
      } else {
        response = await _httpClient.post(Uri.https(BaseUrl.json_base_url, url), headers: headers, body: params);
      }
      debugPrint("request url： ${response.request?.url} \nheaders：${response.headers} \nparams：$params");

      Utf8Decoder decoder = const Utf8Decoder();
      var content = jsonDecode(decoder.convert(response.bodyBytes));
      debugPrint("response： $content");
      errorMessage = content['msg'] ?? content['message'];
      var data = content['data'];
      if ((content['code'] == 0 || content['status'] == true) && data != null) {
        if (data is List) {
          return List<T>.from(data.map((e) => fromJson(e)));
        } else {
          return fromJson(data);
        }
      } else {
        return fromJson('');
      }
    } catch (e) {
      debugPrint(e.toString());
      errorMessage = 'server internal exception';
      exception?.call(e);
    }
    throw Exception(errorMessage);
  }

  static Future<Map<String, dynamic>> requestJson(String url, {method = 'GET', Map<String, dynamic>? params}) async {
    Uri uri = Uri.parse(url);
    var headers = {'Content-Type': 'application/json'};
    http.Response? response;
    if (method == 'GET') {
      response = await _httpClient.get(uri, headers: headers);
    } else {
      response = await _httpClient.post(uri, headers: headers, body: params);
    }
    if (response.statusCode == 200) {
      Utf8Decoder decoder = const Utf8Decoder();
      return jsonDecode(decoder.convert(response.bodyBytes));
    } else {
      debugPrint('Request failed with status: ${response.statusCode}.');
      return {};
    }
  }
}
