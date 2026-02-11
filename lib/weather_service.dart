import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "a54a75531a94f897ccedd69bd4644ced"; // 👈 paste your API key here

  Future<Map<String, dynamic>?> fetchWeather(String city) async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      print("Error: ${response.statusCode}");
      return null;
    }
  }

  Future<Map<String, dynamic>?> fetchForecast(String city) async {
  final url = Uri.parse(
    "https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$apiKey&units=metric",
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return json.decode(response.body);
  } else {
    print("Forecast Error: ${response.statusCode}");
    return null;
  }
}
}






