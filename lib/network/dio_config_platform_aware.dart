import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'api_constants.dart';


class DioConfigPlatformAware {
  DioConfigPlatformAware._();

  static const Duration timeoutDuration = Duration(seconds: 30);

  static Dio createDioInstance() {
    final dioClient = Dio();
    
    dioClient.options = BaseOptions(
      baseUrl: ApiConstants.apiBaseUrl,
      connectTimeout: timeoutDuration,
      receiveTimeout: timeoutDuration,
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    );

    dioClient.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );

    // Set adapter based on platform
    if (!kIsWeb) {
      // For mobile (Android/iOS), you can use IOHttpClientAdapter
      // Uncomment the line below and import 'package:dio/io.dart'
      // dioClient.httpClientAdapter = IOHttpClientAdapter();
      
      // For now, let Dio handle it automatically
    }
    // For web, Dio automatically uses BrowserHttpClientAdapter

    return dioClient;
  }
}
