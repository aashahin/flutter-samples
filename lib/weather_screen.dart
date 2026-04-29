import 'package:flutter/material.dart';
import 'package:flutter_application_1/services.dart';
import 'package:flutter_application_1/weather_model.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  WeatherModel? savedWeather;

  @override
  void initState() {
    super.initState();

    _loadWeather();
  }

  Future<void> _loadWeather() async {
    final Services services = Services();
    final data = await services.getWeather();

    setState(() {
      savedWeather = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (savedWeather == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text('cairo'),
          SizedBox(height: 8),
          Text('الثلثاء'),
          SizedBox(height: 20),
          Text('⛅'),
          Row(
            children: [
              Text(savedWeather!.current.time),
              Text('°C'),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
