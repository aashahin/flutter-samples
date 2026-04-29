import 'package:dio/dio.dart';
import 'package:flutter_application_1/weather_model.dart';

class Services {
  final dio = Dio();

  Future<WeatherModel> getWeather() async {
    final response = await dio.get('https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&current=temperature_2m,wind_speed_10m&hourly=temperature_2m,relative_humidity_2m,wind_speed_10m');
    WeatherModel data = WeatherModel.fromJson(response.data);

    return data;
  }
}