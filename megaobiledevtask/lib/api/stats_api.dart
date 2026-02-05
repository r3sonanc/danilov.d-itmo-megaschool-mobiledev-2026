import 'package:dio/dio.dart'

class StatsApi {
  // TODO: ключ
  static const String apiKey = 'MyKey';

  static const String baseUrl = 'https://api.sstats.net/';

  final Dio _dio;
  StatsApp()
      : _dio = Dio(BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
      ));


  Future<dynamic> get(String path, Map<String, dynamic> query) async {
    final q = Map<String, dynamic>.from(query);

    q['apikey'] = apiKey;

    final res = await _dio.get(path, queryParameters: q);
    return res.data;
  }
}