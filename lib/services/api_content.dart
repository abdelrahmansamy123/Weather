import 'package:dio/dio.dart';

class ApiConstants {
  static const String baseUrl = "https://api.weatherapi.com/v1";
  static const String forecast = "/forecast.json";
  static const String apiKey = "e679243a79e34dabb77185951262904";
}

class DioHelper {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
}
