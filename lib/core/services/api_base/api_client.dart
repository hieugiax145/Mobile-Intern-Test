import 'package:dio/dio.dart';
import 'package:intern_test/core/services/api_base/api_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiClient {
  Dio _dio = Dio();

  ApiClient._create() {
    _dio = Dio(
      BaseOptions(
        method: "GET",
        connectTimeout: Duration(seconds: 60),
        receiveTimeout: Duration(seconds: 60),
        responseType: ResponseType.json,
      ),
    );
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: false,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
    );
  }

  factory ApiClient() {
    final ApiClient apiClient = ApiClient._create();
    return apiClient;
  }
  static ApiClient get instance => ApiClient();

  Future<ApiResponse> request({
    required String url,
    String method = 'GET',
    Map<String, dynamic>? params,
    dynamic body,
    CancelToken? cancelToken,
  }) async {
    try {
      final res = await _dio.request(
        url,
        queryParameters: params,
        data: method == 'GET' ? null : body,
        options: Options(method: method),
        cancelToken: cancelToken,
      );

      return ApiResponse(statusCode: res.statusCode, data: res.data, message: '')
        ..dioResponse = res;
    } on DioException catch (e) {
      final r = e.response;
      String msg = e.message ?? r?.statusMessage ?? 'Request error';
      if (r?.data is Map && (r!.data['message'] is String)) {
        msg = r.data['message'] as String;
      }
      return ApiResponse(statusCode: r?.statusCode ?? 0, data: null, message: msg)..dioResponse = r;
    }
  }
}
