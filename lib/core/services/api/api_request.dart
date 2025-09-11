import 'package:dio/dio.dart';
import 'package:intern_test/core/services/api_base/api_client.dart';
import 'package:intern_test/core/services/api_base/api_response.dart';

class ApiRequest {
  ApiRequest._();

  //here api autosuggest
  static final url =
      "https://autosuggest.search.hereapi.com/v1/autosuggest?at=21.03113%2C105.84916&lang=vi-VN";

  static final key = "THiM6vrKUv3mMRIeHnCzIXobDPx8k3jGYftDMY8r6Qc";

  static Future<ApiResponse> getLocation(String keyword, {CancelToken? cancelToken,int? limit=10}) async {
    return ApiClient.instance.request(url: "$url&q=$keyword&apiKey=$key&limit=$limit", cancelToken: cancelToken);
  }
}
