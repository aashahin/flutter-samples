import 'package:flutter/material.dart';
import 'package:flutter_application_1/weather_screen.dart';
import 'package:hive_flutter/adapters.dart';

// import 'mylibrary_screen.dart';

void main() async{
  // Ensure Widgets inited
  WidgetsFlutterBinding.ensureInitialized();

  // Init hive
  await Hive.initFlutter();

  // Open/Create The box
  await Hive.openBox('lib');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}
