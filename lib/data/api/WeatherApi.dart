import 'package:dio/dio.dart';

class WeatherApi {
  final dio = Dio();

  Future<Map<String, dynamic>> fetchWeather(String lat, String long) async {
    final response = await dio.get(
      "https://api.openweathermap.org/data/2.5/weather",
      queryParameters: {
        "lat": lat,
        "lon": long,
        "appid": "2bf98ca315e888390f610f435d47b066",
        "date": "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}",
        "units": "metric"
      }
    );

    return response.data;
  }
}