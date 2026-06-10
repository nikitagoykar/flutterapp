class Weather {
  final String city;
  final double temp;
  final int humidity;
  final double windSpeed;
  final String condition;

  Weather({
    required this.city,
    required this.temp,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'],
      temp: (json['main']['temp']).toDouble(),
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed']).toDouble(),
      condition: json['weather'][0]['main'],
    );
  }
}