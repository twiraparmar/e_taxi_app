import 'package:dio/dio.dart';

class ExtendedLogInterceptor extends LogInterceptor {
  ExtendedLogInterceptor({
    super.request = true,
    super.requestHeader = true,
    super.requestBody = false,
    super.responseHeader = true,
    super.responseBody = false,
    super.error = true,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.data is FormData) {
      FormData formData = options.data as FormData;
      logPrint('*** Request Data ***');
      // Extract fields
      for (var entry in formData.fields) {
        logPrint('${entry.key}: ${entry.value}');
      }
      //Finally send the data for FormData
      super.onRequest(options, handler);
    } else {
      // Fall back to default logging
      super.onRequest(options, handler);
    }
  }
}
