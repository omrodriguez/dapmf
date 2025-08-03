import 'package:flutter/material.dart';
import 'pages/codigo_7_1_my_home_page.dart';
import 'pages/codigo_7_2_pagina1.dart';
import 'pages/codigo_7_3_pagina2.dart';

void main() {
  runApp(MyApp(),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
        useMaterial3: true,
      ),
      routes: {
        '/': (context) => const MyHomePage(),
        '/pagina1': (context) => const Pagina1(),
        '/pagina2': (context) => const Pagina2(),
      },
      initialRoute: '/',
    );}}