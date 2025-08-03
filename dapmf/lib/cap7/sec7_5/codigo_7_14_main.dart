import 'package:flutter/material.dart';
import 'codigo_7_12_pagina_login.dart';
import 'codigo_7_13_my_home_page.dart';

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
        switch(settings.name) {
          case '/login' : return MaterialPageRoute(
            builder: (context) {
              return const PaginaLogin();});
          default: {
            return MaterialPageRoute(
              builder: (context) {
                return MyHomePage();
              });}}},
      initialRoute: '/',);}}