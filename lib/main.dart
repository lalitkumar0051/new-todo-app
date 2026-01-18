import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive_setup_tut/model/todo_model.dart';
import 'package:hive_setup_tut/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Init Hive
  await Hive.initFlutter();

  // 2. register adapter
  Hive.registerAdapter(TodoModelAdapter());

  // 2. open a box (like a local table / collection)
  await Hive.openBox<TodoModel>('todoBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.amber)),
      home: HomePage(),
    );
  }
}
