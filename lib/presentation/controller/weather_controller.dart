import 'package:get/get.dart';
import 'package:weather_flutter_app/Domain/entities/weather.dart';
import 'package:weather_flutter_app/Domain/entities/weather_forecast.dart';
import 'package:weather_flutter_app/presentation/usecases/get_cities_usecase.dart';
import 'package:weather_flutter_app/presentation/usecases/weather_forcast_usecase.dart';

class WeatherController extends GetxController {
  final SearchCitiesUseCase searchCity;
  final GetForecastUseCase getForecast;

  WeatherController(this.searchCity, this.getForecast);

  final cities = <Weather>[].obs;
  final forecast = <WeatherForecast>[].obs;

  final isLoading = false.obs;
  final error = ''.obs;

  Future<void> search(String query) async {
    if (query.length < 3) return;

    isLoading.value = true;
    error.value = '';

    try {
      cities.value = await searchCity(query);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadForecast(String locationKey) async {
    isLoading.value = true;
    error.value = '';

    try {
      forecast.value = await getForecast(locationKey);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}






