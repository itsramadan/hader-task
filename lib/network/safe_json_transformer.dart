import 'package:dio/dio.dart';

class SafeJsonTransformer extends Transformer {
  final Transformer _delegate = FusedTransformer();

  @override
  Future<String> transformRequest(RequestOptions options) => _delegate.transformRequest(options);

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    try {
      return await _delegate.transformResponse(options, responseBody);
    } on FormatException {
      return null;
    }
  }
}