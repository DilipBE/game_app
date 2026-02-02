import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_flutter_app/data/network/dio_client.dart';
import 'package:weather_flutter_app/presentation/controller/weather_controller.dart';
import 'package:weather_flutter_app/presentation/repository/weather_repository_impl.dart';
import 'package:weather_flutter_app/presentation/ui/weather_screen.dart';
import 'package:weather_flutter_app/presentation/usecases/get_cities_usecase.dart';
import 'package:weather_flutter_app/presentation/usecases/weather_forcast_usecase.dart';
import 'data/datasource/weather_data_source.dart';

void main() {
  final dio = DioClient().dio;
  final remote = WeatherRemoteDataSource(dio);
  final repo = WeatherRepositoryImpl(remote);
  final useCase = SearchCitiesUseCase(repo);
  final forecastUsecase = GetForecastUseCase(repo);

  Get.put(WeatherController(useCase,forecastUsecase));

  runApp(GetMaterialApp(home: WeatherPage()));
}

