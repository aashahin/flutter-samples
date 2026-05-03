import 'package:flutter/material.dart';
import 'package:flutter_application_1/cubits/todo_cubit.dart';
import 'package:flutter_application_1/todos_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'todo_model.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  // Init hive
  await Hive.initFlutter();

  Hive.registerAdapter(TodoModelAdapter());

  // Open/Create The box
  await Hive.openBox('todo');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(create: (context) => TodoCubit(),
      child: TodosScreen(),
      ),
    );
  }
}
