import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/api_content.dart';

class WeatherService {
  final Dio dio;

  WeatherService(this.dio);
  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
      var response = await dio.get(
        "${ApiConstants.baseUrl}${ApiConstants.forecast}",
        queryParameters: {'key': ApiConstants.apiKey, 'q': cityName, 'days': 1},
      );

      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errorMsg =
          e.response?.data["error"]["message"] ??
          "OOps there was an error, try later";

      throw Exception(errorMsg);
    } catch (e) {
      log(e.toString());
      throw Exception("Oops there was an error, try later");
    }
  }
}
