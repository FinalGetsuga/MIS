import 'package:flutter/material.dart';
import 'package:lab1/screens/details.dart';
import 'package:lab1/screens/index.dart';

void main () {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Распоред за испити - 215027",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlueAccent)
      ),
      initialRoute: "/",
      routes: {
        '/': (context) => const MyHomePage(title: 'Распоред за испити - 215027'),
        '/details': (context) => const DetailsPage(),
      },
    );
  }
}

