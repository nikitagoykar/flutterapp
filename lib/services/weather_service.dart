


  // static const String apiKey = 'ef046ef4ed1305670eda982687a7ed5e';

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
static const String apiKey = 'ef046ef4ed1305670eda982687a7ed5e';

Future<Weather> getWeather(String city) async {
final response = await http.get(
Uri.parse(
'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric',
),
);

if (response.statusCode == 200) {
final json =
jsonDecode(response.body);

return Weather.fromJson(json);
}

throw Exception('Failed to load weather');
}
}