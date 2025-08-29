import "dart:io";

import "package:dio/dio.dart";
import "package:get_it/get_it.dart";
import "package:coincap/models/config.dart";

class HTTPService {
  final Dio dio = Dio();
  final String _auth_header_key = "x_cg_demo_api_key";

  AppConfig? _appConfig;
  String? _baseURL;
  String? _apiKey;

  HTTPService() {
    _appConfig = GetIt.instance.get<AppConfig>();
    //assert(_appConfig == null);

    _baseURL = _appConfig!.COIN_API_BASE_URL;
    _apiKey = _appConfig!.COIN_API_API_KEY;
  }

  Options _getRequestOptions() {
    return Options(
      headers: {
        _auth_header_key: _apiKey,
        Headers.acceptHeader: Headers.jsonContentType,
      },
    );
  }

  Future<Response?> get(
    {
      required String path,
      bool withAuth=true
    }
  ) async {
    try {
      String _url = "${_baseURL}${path}";
      Response? _response = await dio.get(
        _url,
        options: withAuth ? _getRequestOptions() : null,
      );
      return _response;
    } catch (e) {
      print('Unable to perform get request - $e');
      return null;
    }
  }
}