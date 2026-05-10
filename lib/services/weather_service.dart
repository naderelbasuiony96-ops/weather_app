import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'http://api.openweathermap.org/data/2.5';
  final String apiKey = '1eb5e528783f51a395dedce0ef6ef158';
  WeatherService(this.dio);
  Future<WeatherModel> getWeatherData({required String cityname}) async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast?id=524901&appid=$apiKey&units=metric&q=$cityname',
      );
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errMessage =
          e.response?.data['error']['message'] ??
          'sorry there was an error,try later';
      throw Exception(errMessage);
    } catch (e) {
      log(e.toString());
      throw Exception('sorry there was an error,try later');
    }
  }
}
