import 'package:flutter/material.dart';
import 'package:weather/models/weather.dart';
import 'package:weather/services/weather_service.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController cityController =
  TextEditingController();

  final WeatherService weatherService =
  WeatherService();

  Future<Weather>? weatherFuture;

  String getWeatherIcon(String condition) {
    if (condition == "Clear") {
      return "assets/clear.png";
    } else if (condition == "Rain") {
      return "assets/heavyrain.png";
    } else {
      return "assets/lightcloud.png";
    }
  }

  void searchWeather() {
    if (cityController.text.trim().isEmpty) {
      return;
    }

    setState(() {
      weatherFuture = weatherService.getWeather(
        cityController.text.trim(),
      );
    });
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth =
        MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal:
                screenWidth > 700 ? 100 : 0,
              ),
              child: TextField(
                controller: cityController,
                decoration: const InputDecoration(
                  hintText: 'Search City',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: searchWeather,
              child: const Text('Get Weather'),
            ),

            const SizedBox(height: 30),

            if (weatherFuture != null)
              FutureBuilder<Weather>(
                future: weatherFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }

                  if (snapshot.hasError) {
                    return const Text(
                      'City not found',
                      style: TextStyle(fontSize: 18),
                    );
                  }

                  if (!snapshot.hasData) {
                    return const SizedBox();
                  }

                  final weather = snapshot.data!;

                  return LayoutBuilder(
                    builder:
                        (context, constraints) {
                      double cardWidth =
                      constraints.maxWidth >
                          700
                          ? 500
                          : constraints
                          .maxWidth *
                          0.9;

                      return Card(
                        elevation: 5,
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                              15),
                        ),
                        child: SizedBox(
                          width: cardWidth,
                          child: Padding(
                            padding:
                            const EdgeInsets.all(
                                20),
                            child: Column(
                              mainAxisSize:
                              MainAxisSize.min,
                              children: [
                                Text(
                                  weather.city,
                                  style:
                                  const TextStyle(
                                    fontSize: 28,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),

                                const SizedBox(
                                    height: 15),

                                Image.asset(
                                  getWeatherIcon(
                                    weather
                                        .condition,
                                  ),
                                  height: 100,
                                  width: 100,
                                ),

                                const SizedBox(
                                    height: 15),

                                Text(
                                  '${weather.temp}°C',
                                  style: TextStyle(
                                    fontSize:
                                    screenWidth *
                                        0.08,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),

                                const SizedBox(
                                    height: 10),

                                Text(
                                  weather.condition,
                                  style:
                                  const TextStyle(
                                    fontSize: 20,
                                  ),
                                ),

                                const SizedBox(
                                    height: 10),

                                Text(
                                  'Humidity: ${weather.humidity}%',
                                  style:
                                  const TextStyle(
                                    fontSize: 18,
                                  ),
                                ),

                                const SizedBox(
                                    height: 5),

                                Text(
                                  'Wind: ${weather.windSpeed} km/h',
                                  style:
                                  const TextStyle(
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}