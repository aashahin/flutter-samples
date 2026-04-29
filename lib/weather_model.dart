class WeatherModel {
  final Current current;
  final Hourly hourly;

  WeatherModel({required this.current, required this.hourly});

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
        current: Current.fromJson(json['current']),
        hourly: Hourly.fromJson(json['hourly'])
    );
  }
}

class Current {
  final String time;
  final double temperature_2m;
  final double windSpeed10m;

  Current({
    required this.time,
    required this.temperature_2m,
    required this.windSpeed10m,
  });

  factory Current.fromJson(Map<String, dynamic> json) {
    return Current(
      time: json["time"],
      temperature_2m: (json["temperature_2m"] as num).toDouble(),
      windSpeed10m: (json["wind_speed_10m"] as num).toDouble(),
    );
  }
}

class Hourly {
  final List<String> time;
  final List<double> windSpeed10m;
  final List<double> temperature_2m;
  final List<double> relativeHumidity2m;

  Hourly({
    required this.time,
    required this.windSpeed10m,
    required this.temperature_2m,
    required this.relativeHumidity2m,
  });

  factory Hourly.fromJson(Map<String, dynamic> json) {
    return Hourly(
      time: List<String>.from(
        json['time']
      ),
      windSpeed10m: List<double>.from(
        json['wind_speed_10m'].map((e) => (e as num).toDouble()),
      ),
      temperature_2m: List<double>.from(
        json['temperature_2m'].map((e) => (e as num).toDouble()),
      ),
      relativeHumidity2m: List<double>.from(
        json['relative_humidity_2m'].map((e) => (e as num).toDouble()),
      ),
    );
  }
}
