import 'package:dio/dio.dart';
import 'package:weather_flutter_app/data/constant/api_constant.dart';
import 'package:weather_flutter_app/data/models/weather_forecast.dart';
import 'package:weather_flutter_app/data/models/weather_model.dart';

class WeatherRemoteDataSource {
  final Dio dio;

  WeatherRemoteDataSource(this.dio);

  Future<List<WeatherModel>> fetchCities(String city) async {
    try {
      final response = await dio.get(
         ApiConstants.cityUrl,
        queryParameters: {'q':city,
          'apikey': ApiConstants.apiKey,}
      );

      final List data = response.data as List;
      return data.map((e) => WeatherModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['Message'] ?? 'City search failed',
      );
    }
  }

  Future<List<WeatherForecastModel>> fetchForecast(String cityKey) async {
    try {
      final response = await dio.get(
        '${ApiConstants.weatherForcast}$cityKey',
        queryParameters: {
          'apikey': ApiConstants.apiKey,
          'metric': true,
        },
      );

      final List forecasts = response.data['DailyForecasts'];
      return forecasts
          .map((e) => WeatherForecastModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['Message'] ?? 'Forecast fetch failed',
      );
    }
  }
}


