import 'package:dio/dio.dart';
import 'api_constants.dart';

class DioConfig {
  DioConfig._();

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

    // IOHttpClientAdapter only works on mobile (Android/iOS)
    // For web, Dio uses BrowserHttpClientAdapter automatically
    // No need to explicitly set httpClientAdapter

    return dioClient;
  }
}
