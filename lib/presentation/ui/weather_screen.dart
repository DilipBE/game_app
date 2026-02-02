import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_flutter_app/presentation/controller/weather_controller.dart';


class WeatherPage extends StatelessWidget {
  final controller = Get.find<WeatherController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(title: const Text('Weather Forecast')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              textInputAction: TextInputAction.search,
              onChanged:(val) {
                if(val.length>2){
                  controller.search(val);
                }else{
                  controller.cities.clear();
                  controller.forecast.clear();
                }
              },
              decoration: InputDecoration(
                hintText: 'Search city',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // City Results
          Obx(() {
            if (controller.isLoading.value) {
              return const CircularProgressIndicator();
            }

            return SizedBox(
              height: 180,
              child: ListView.builder(
                itemCount: controller.cities.length,
                itemBuilder: (_, i) {
                  final city = controller.cities[i];
                  return Card(
                    margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: ListTile(
                      leading: const Icon(Icons.location_city),
                      title: Text(city.cityName),
                      subtitle:
                      Text('${city.state}, ${city.country}'),
                      onTap: () {
                        controller.loadForecast(city.key);
                      },
                    ),
                  );
                },
              ),
            );
          }),

          // 5 Day Forecast
          Expanded(
            child: Obx(() {
              if (controller.forecast.isEmpty) {
                return const Center(
                    child: Text('Search a city to view forecast'));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.forecast.length,
                itemBuilder: (_, i) {
                  final f = controller.forecast[i];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.wb_sunny,
                        color: Colors.orange,
                        size: 30,
                      ),
                      title: Text(
                        '${f.maxTemp}° / ${f.minTemp}°',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold),
                      ),
                      subtitle:
                      Text('${f.dayPhrase} • ${f.nightPhrase}'),
                      trailing: Text(f.date),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}





