import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:news_v3/bloc/news_cubit.dart';
import 'package:news_v3/models/news_model.dart';
import 'package:news_v3/ui/home_screen.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  
  Hive.registerAdapter(ArticlesAdapter());
  Hive.registerAdapter(SourceAdapter());

  await Hive.openBox<Articles>('news_box');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsCubit()..fetchAllNews(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'News App',
        home: HomeScreen(),
      ),
    );
  }
}
