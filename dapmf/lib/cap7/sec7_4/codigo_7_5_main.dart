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
      onGenerateRoute: (settings) {
        final ruta = settings.name;
        switch(ruta) {
          case '/pagina1': 
             return MaterialPageRoute(builder: (context) => const Pagina1());
          case '/pagina2': 
             return MaterialPageRoute(builder: (context) => const Pagina2());
          default: 
             return MaterialPageRoute(builder: (context) => const MyHomePage());
        }
      },
      initialRoute: '/',
    );}}